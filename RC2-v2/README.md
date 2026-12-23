# RC2-v2 build commands

Quantized re-import of RC2 from the raw tiles with the current Nornir pipeline. This file lists the commands in
order, each non-default argument with its reason, and how to resume. It holds no pipeline code and no volume state.
Run everything through `nornir-build` (or `python -m nornir_buildmanager`). `<volume>` is the RC2-v2 volume folder and
`<raw>` is the raw data for one section.

## 1. Import (one section at a time)

```
nornir-build <volume> ImportIDoc <raw>
```

- Quantized import is the default; `-NoCrush` is not used, so no `-CameraBpp` is given (quantization measures its own
  noise step).
- Raw tiles are copied to local disk first and the local copy is imported, then deleted. Reason: reading the raw share
  directly is the slow part, so the copy is the limit.
- `NORNIR_IMPORT_STAGE_DIR` and `NORNIR_IMPORT_CACHE_PATH` point at local scratch folders, one pair per parallel
  importer. Reason: parallel importers must not share staging files.
- Check afterwards that each section is linked in `<volume>/TEM/VolumeData.xml`. Two importers saving that file at the
  same time can drop each other's `Section_Link`; relink any that are missing.
- Sections whose raw tiles cannot be decoded are rebuilt from the earlier RC2 Raw8 data. Reason not recorded here in
  detail: the choice was made per section when the raw tiles were found unreadable.

## 2. Lock the mosaics (before any later build)

```
nornir-build SetTransformLock <volume> -Locked 1 -Sections <first>-<last> -Transform '^(Stage|Prune|Translated_Prune|Grid)$'
```

Reason: annotations are mapped through the section mosaics, so they must not change. This pipeline does not validate,
so it cannot clean anything. Never run `-Locked 0` without the owner's go-ahead.

## 3. Shading gains

```
nice -n 15 nornir-build <volume> TileGains -Channels TEM -Filters Quantized -Sections <list>
```

- `-Filters Quantized`: the shading is fitted from the quantized level 001 tiles, not from raw.
- `-Sections`: batches of 50 sections, each tried twice. Reason: a failed batch can be retried without redoing the
  rest. A finished batch is not repeated.
- Sections rebuilt from legacy Raw8 data are left out of `-Sections`. Reason: their pixels are not from the quantized
  import.
- Every section keeps its stored shade field; the field is a recorded, reversible correction applied by readers.
- `nice -n 15`: the host is shared. Operator setting, not part of the recipe.

## 4. Assemble tiles

```
NORNIR_RUN_ID=<run id> nice -n 15 nornir-build -debug -computational_library <cupy|numpy> <volume> \
  AssembleTiles -Channels TEM -Filters Quantized -Transform Stage -Sections <first>-<last>
```

- `-Transform Stage`: assemble from the Stage mosaic. Reason: the pipeline assembles from any `.mosaic`, and the Stage
  mosaic is the one available before registration.
- `-Channels TEM -Filters Quantized`: the only channel and filter in the volume.
- `-computational_library`: `cupy` uses the GPU; `numpy` uses the CPU and gives the same result to within a grey
  level of float rounding. Use `numpy` lanes when the GPU is busy. Operator setting.
- `-Sections`: split the section range into non-overlapping ranges, one process each, so no section is built twice at
  once. Choose the number of lanes from measured load. Operator setting.
- `-debug`: a fatal traceback goes to stderr only, so pipe the output through `tee` to keep a log.
- Do not set `NORNIR_POOL_EXIT_TIMEOUT`; the default applies.

## 5. Resume after a stop

Stop a lane with one SIGINT to its Python process, then wait about 30 seconds (see the nornir-build-run skill). Run the
same AssembleTiles command again over the same range. Finished sections are skipped. A tileset level that lacks its
completion mark is refilled, and a section whose shade or gain checksum differs from the filter's is rebuilt
("Optimized tileset was built with another shade field").
