title Mosaic
nornir-build %1 MosaicNoTranslate -InputFilter Leveled -RegistrationDownsample 4 -InputTransform Prune -OutputTransform Grid -Channels TEM -Threshold 0.1 -Sections %2
title Assemble
nornir-build %1 Assemble -Channels TEM -Filters Leveled -Downsample 8,16,32 -NoInterlace -Transform Grid -Sections %2
