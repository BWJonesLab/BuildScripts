title Mosaic
nornir-build %1 Mosaic -InputFilter Leveled -RegistrationDownsample 4 -InputTransform Prune -OutputTransform Grid -Channels TEM -MinOverlap .025 -Sections %2  -MeshSize 11
title Assemble
nornir-build %1 Assemble -Channels TEM -Filters Leveled -Downsample 8,16,32 -NoInterlace -Transform Grid -Sections %2
title MosaicReport
nornir-build %1 MosaicReport -PruneFilter Raw8 -ContrastFilter Raw8 -AssembleFilter Leveled -AssembleDownsample 16 -Output MosaicReport