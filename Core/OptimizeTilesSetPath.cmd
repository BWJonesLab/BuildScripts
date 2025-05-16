AssembleTiles %1
nornir-build %1 AssembleTiles -Channels TEM -Filters Leveled -Transform Grid -Shape 1024 %SECTIONS%
title CreateVikingXML
nornir-build %1 CreateVikingXML -OutputFile Mosaic