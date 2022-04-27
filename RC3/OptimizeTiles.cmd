title AssembleTiles %2
nornir-build %1 AssembleTiles -Channels TEM -Filters Leveled -Transform Grid -Shape 1024 -Sections %2
title CreateVikingXML %2
nornir-build %1 CreateVikingXML -OutputFile SliceToVolume -StosGroup SliceToVolume1 -StosMap SliceToVolume