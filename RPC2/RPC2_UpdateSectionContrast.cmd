title Prune
nornir-build %1 Prune -InputFilter Raw8 -Downsample 4 -Channels TEM -Threshold 10.0 -Sections %2
title Histogram
nornir-build %1 Histogram -Filters Raw8 -InputTransform Prune -Downsample 4 -Channels TEM -Sections %2
title AdjustContrast %1
nornir-build %1 AdjustContrast -InputFilter Raw8 -OutputFilter Leveled -InputTransform Prune -Channels TEM -Sections %2
title Assemble %1
nornir-build %1 Assemble -Channels TEM -Filters Leveled -Downsample 8,16,32 -NoInterlace -Transform Grid -Sections %2