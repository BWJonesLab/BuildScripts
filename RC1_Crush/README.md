# RC1_Crush: build commands

RC1 serial-section TEM volume in the quantized format. Commands run through `nornir-build` (or the TEM scripts) from the
nornir-build container. `<volume>` is the volume folder. Where a reason is not recorded anywhere it says so.

Quantized format: each tile is an 8-bit code plus per-level parameters; the filter is named `Quantized`. See the
quantized tiles reference (https://connectomes.pitt.edu/reference/quantized-tiles.html).

## 1. Import the raw MRC files

    nornir-build <volume> ImportMRC <import dir> -CropTo 4080

- Quantized import is the default. `-NoCrush` turns it off and is not used.
- `-CropTo 4080`: tiles are cut to 4080 px (MRC[8:4088, 8:4088]) because the mosaics this volume uses assume that crop.
- No `-CameraBpp`: nornir applies it to legacy (`-NoCrush`) imports only.
- Environment: `NORNIR_IMPORT_STAGE_DIR` on local disk with at least 100 GB free (staging copies three MRC files ahead and
  is about 3 to 4 times faster than reading the network share in place); `NORNIR_IMPORT_CACHE_PATH` on a writable folder
  when the raw-data share is read-only.
- ImportMRC has no `-Sections`. To trial one section, import from a local folder of symlinks to that MRC plus its
  `Histogram-N.xml`.
- Size: the volume is about 13% of the MRC size (11.3 TB to 1.47 TB for 343 sections); plan a target share at 13 to 15%.
- About 1.9 minutes per section at about 300 MB/s aggregate.
- The exact production command line is not recorded.

## 2. Mosaics

`Mosaic` is not run. The Stage, Translated and Grid mosaics were copied from the original RC1 volume, converted to nornir
format, tile names rewritten, and shifted to a zero origin (Assemble requires one), because the annotations were made on
those mosaics. ImportMRC's own Stage is kept as `Stage_ImportMRC.mosaic` and is not used. Every transform is locked.

## 3. Tiles and pyramids (one section per invocation)

    nornir-build <volume> BuildTilePyramids -Channels TEM -Filters Quantized -Sections <n> \
      --then AssembleTiles -Channels TEM -Filters Quantized -Transform Grid -Shape 512,512 -Sections <n>

- One section per invocation: whole-volume runs fail with CIFS EAGAIN.
- `-Filters Quantized`: the quantized encoding already normalises contrast, so there is no Leveled filter and no
  AdjustContrast (it took 38 minutes for 2 sections). Assembled images and masks are built straight from the quantized
  tiles and stay in quantized form.
- `-Shape 512,512`: the tile shape the volume's tilesets already have. Why that shape: reason not recorded.
- AssembleTiles takes about 6.5 minutes per section with 2 processes; creating files on the share is the limit (16 copy
  workers beat 48 or 96).
- CreateVikingXML is run once after the loop, not per section.

## 4. Registration

The slice-to-slice (stos) group is `Grid` at downsample 16 (`Grid16`). It holds the masked registrations (made with the
Assemble masks) from the original RC1 volume's groups, redone and refined. Hand fixes go in `Grid16/Manual`, and the
pipeline copies them in. Registrations are served through the StosMap.

    nornir-build <volume> SliceToVolume -Downsample 16 -InputGroup Grid -InputMap StosMap -OutputGroup SliceToVolume -NoLinearBlend
    nornir-build <volume> ScaleVolumeTransforms -InputGroup SliceToVolume -InputDownsample 16 -OutputDownsample 1
    nornir-build <volume> LinearizeVolume -InputGroup SliceToVolume -InputDownsample 1 -OutputGroup SliceToVolumeLinear \
      -min_blend 0.005 -max_blend 0.05 -travel_limit 512 -reblend_iterations 8 -reblend_tolerance 0.5
    nornir-build <volume> CreateVikingXML -OutputFile SliceToVolume -StosGroup SliceToVolume1 -StosGroup SliceToVolumeLinear1 -StosMap SliceToVolume

- CreateVikingXML also writes `SliceToVolume1.zip` and `SliceToVolumeLinear1.zip`, so a changed hand fix reaches the served
  volume by running the four commands above (they skip unchanged work by checksum).
- To bring a hand fix in `Grid16/Manual` into the group first, run `RefineSectionAlignment -SectionMap StosMap -Filters Quantized
  -MappedSections <n> -InputGroup Grid -InputDownsample 32 -OutputGroup Grid -OutputDownsample 16`; it copies the Manual
  file in and updates the group's checksums. Fix the image and mask paths in a hand-fixed file to the same depth as the
  other files in `Grid16/Manual` (`../../<section>/TEM/...`) before installing it.
- `-NoLinearBlend`: reason not recorded.
- A locked Grid16 entry makes the pipeline skip its Manual file: unlock that entry, rerun, lock it again.
- Refine is not bit-reproducible between runs (median difference 0, maximum 0.02 NCC).
- CreateVikingXML takes under a minute for one changed section (4 minutes for a full regeneration); regenerate it, never hand-edit it. It merges `About.xml`, so overlays and the
  annotation link in `About.xml` survive; check the ChannelInfo count after each run.

## 5. Resuming a stopped build

- Stages skip finished work by checksum: rerun the same command. Tile loops skip sections already done; a stopped
  import resumes per tile.
- After a failure, decode every PNG of the interrupted section (each ends with IEND), with few threads (the share returns
  transient EMFILE above about 32). Verify from inside the container: the host's mount shows stale files for about 10 s
  after a container write.
- Before installing a new nornir image, stop the import and unmount the raw-data share; the rebuild kills a running
  import. After an upgrade the first run may rebuild stages because of checksum changes.
- Stop a stuck job by its process id. Run one pipeline at a time on the volume.
- Deleting `VolumeData.db` makes the next pipeline rebuild it from all the XML (about 40 minutes for this volume).
