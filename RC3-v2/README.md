# RC3-v2

Build commands for RC3-v2, the quantized (gain-first) rebuild of RC3, in the order they were run. `<volume>` is the volume folder.
Every command is `nornir-build <volume> <Pipeline> <arguments>`. Where a reason is not written down, it says "reason not recorded".
This file holds commands, reasons and resume steps only; the volume's own `VOLUME_STATE.md` holds its state.

## 1. Import

`nornir-build <volume> ImportIDoc <local copy of one raw section>`, one section per run.
- Raw sections are copied to local disk first and imported from there. Reason: four lanes reading the network share in place gave 24 MB/s in total; copying with 16 streams gave about 272 MB/s.
- Gain-first quantized import is the default; no flag is needed.
- Quantized tiles get no `AdjustContrast`, so the quantized values stay as imported. The assembled images are adjusted into a `Leveled` filter that holds only assembled images (`AdjustAssembledContrast -InputFilter Quantized -OutputFilter Leveled -Downsample 16,32`), and alignment runs on `Leveled`.

## 2. Prune

`Prune -DefaultThreshold 400`, in noise-step units (quantized prune scores scale with 1/(CrushCodeSpan x CrushStep), so the 2022 Raw8 scores cannot be reused).
- Reason for 400: on the measured sections, blank and fold tiles scored 130-510 noise steps and tissue 686 or more, except two low-contrast sections.
- A per-section `SetPruneCutoff` is used only where the 2022 kept-tile count must be matched.

## 3. Mosaic

The 2022 `Translated_Prune` and `Grid` mosaics are reused wherever they register the new tiles; they are installed locked. Reason: the current translate misjoined some large tile blocks and the 2022 C++ grids scored better than a recomputed refine on the test sections.
- Gate used to decide whether the 2022 mosaic fits: median overlap NCC >= 0.30 and the fraction of pairs at or below the section's noise floor <= 0.10 (derived from a seed of 10 sections; reason for these exact cutoffs not recorded beyond that seed).
- Mosaic arguments for sections that were recomputed: reason not recorded.
- Repairs move tiles rigidly, with no grid refine.

## 4. Retile (shading rebuild and tilesets), per section

1. `TileGains -Channels TEM -Filters Quantized` (backfills the shade field from level 4).
2. Delete the section's `Quantized`, `Mask` and `Blob` image PNGs at downsample 16, 32 and 64 so the next step rebuilds them. The old `Tileset` is not renamed or kept; `AssembleTiles` replaces it in place.
3. `Assemble -Channels TEM -Filters Quantized -Downsample 16,32,64`
4. `BuildImagePyramids -Channels TEM -Filters Mask -Downsample 16,32,64`
5. `AssembleTiles -Channels TEM -Filters Quantized -Transform Grid -Shape 512,512` (only for sections that had a tileset). `512,512` is the tile size of the served tileset.
6. `CreateBlobFilter -Channels TEM -InputFilter Quantized -Levels 16,32,64 -OutputFilter Blob -Radius 9 -Median 7 -Max 3`. The levels match the existing Blob images; reason for the radius, median and max values: same as the existing Blob images, source not recorded.
Steps 5 and 6 may run in either order; 5 runs first.
Check after each section: the level-16, 32 and 64 images exist for Quantized, Mask and Blob, and level 001 of the tileset is not empty.

## 5. Weak mosaics

Candidates are sections with a survey score of 10 or more. Install a recalculated mosaic only when the gate's 5th percentile rises, pairs at the noise floor fall below 1%, and no tile becomes isolated. Sections whose placements were set in review stay locked.

## 6. Resume a stopped build

The retile runs as parallel lanes over a list of sections, with a shared queue folder holding: the section lists, a `claimed` file and a `done` file per list. A lane takes the next section that is not in `claimed` (under a file lock), writes it to `claimed`, runs the steps, and on success appends it to `done`.
- **Drain (stop at a section boundary):** under the lock, append both lists to every `claimed` file. Lanes finish their current section and exit.
- **Stop now (an image change affects the running stage):** kill the lane scripts and their `nornir-build` processes, then restore the queue.
- **Restore and relaunch:** copy each `done` file over its `claimed` file, then start the lanes again with the same commands. Sections cut off mid-run are redone; finished steps are skipped by checksum.
- A failed section is logged and skipped; it stays out of `done` and is retried after the next restore.
