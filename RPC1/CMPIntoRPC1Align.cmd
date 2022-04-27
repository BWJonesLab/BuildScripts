
REM Be sure to adjust the downsample level to match the level used to align the CMP and TEM images. 
title Create CMP Slice-to-slice alignment Group
nornir-build X:\Volumes\RPC1 CreateStosGroup -StosGroup CMP -Downsample 8
nornir-build X:\Volumes\RPC1 CreateStosGroup -StosGroup CMP -Downsample 16
title TODO: Add .stos transforms to the Slice-to-slice alignment group
REM Below is a template for .stos files.  Add one for each CMP section:
REM nornir-build %1 D:\Volumes\RPC1 AddStos -File <path> -Block TEM -StosGroup CMP -ControlSection #### -ControlChannel #### -ControlFilter Leveled -ControlDownsample 8 -MappedSection 565 -MappedChannel ## -MappedFilter ShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build X:\Volumes\RPC1 AddStos -File X:\Volumes\RPC1\TEM\CMPManualStos\439-440_E.stos -Block TEM -StosGroup CMP -ControlSection 440 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 16 -MappedSection 439 -MappedChannel E -MappedFilter ShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build X:\Volumes\RPC1 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 440 -MappedSection 439

nornir-build X:\Volumes\RPC1 AddStos -File X:\Volumes\RPC1\TEM\CMPManualStos\460-461_G.stos -Block TEM -StosGroup CMP -ControlSection 461 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 16 -MappedSection 460 -MappedChannel G -MappedFilter ShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build X:\Volumes\RPC1 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 461 -MappedSection 460

nornir-build X:\Volumes\RPC1 AddStos -File X:\Volumes\RPC1\TEM\CMPManualStos\481-482_TT.stos -Block TEM -StosGroup CMP -ControlSection 482 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 16 -MappedSection 481 -MappedChannel TT -MappedFilter ShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build X:\Volumes\RPC1 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 482 -MappedSection 481

nornir-build X:\Volumes\RPC1 AddStos -File X:\Volumes\RPC1\TEM\CMPManualStos\523-524_E.stos -Block TEM -StosGroup CMP -ControlSection 524 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 16 -MappedSection 523 -MappedChannel E -MappedFilter ShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build X:\Volumes\RPC1 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 524 -MappedSection 523

nornir-build X:\Volumes\RPC1 AddStos -File X:\Volumes\RPC1\TEM\CMPManualStos\544-545_G.stos -Block TEM -StosGroup CMP -ControlSection 545 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 8 -MappedSection 544 -MappedChannel G -MappedFilter ShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build X:\Volumes\RPC1 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 545 -MappedSection 544

nornir-build X:\Volumes\RPC1 AddStos -File X:\Volumes\RPC1\TEM\CMPManualStos\565-564_YY.stos -Block TEM -StosGroup CMP -ControlSection 564 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 16 -MappedSection 565 -MappedChannel yy -MappedFilter ShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build X:\Volumes\RPC1 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 564 -MappedSection 565

nornir-build X:\Volumes\RPC1 AddStos -File X:\Volumes\RPC1\TEM\CMPManualStos\649-650_G.stos -Block TEM -StosGroup CMP -ControlSection 650 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 8 -MappedSection 649 -MappedChannel G -MappedFilter ShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build X:\Volumes\RPC1 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 650 -MappedSection 649

nornir-build X:\Volumes\RPC1 AddStos -File X:\Volumes\RPC1\TEM\CMPManualStos\670-669_YY.stos -Block TEM -StosGroup CMP -ControlSection 669 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 8 -MappedSection 670 -MappedChannel yy -MappedFilter ShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build X:\Volumes\RPC1 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 669 -MappedSection 670

nornir-build X:\Volumes\RPC1 AddStos -File X:\Volumes\RPC1\TEM\CMPManualStos\691-690_G.stos -Block TEM -StosGroup CMP -ControlSection 690 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 16 -MappedSection 691 -MappedChannel G -MappedFilter ShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build X:\Volumes\RPC1 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 690 -MappedSection 691

nornir-build X:\Volumes\RPC1 AddStos -File X:\Volumes\RPC1\TEM\CMPManualStos\712-711_TT.stos -Block TEM -StosGroup CMP -ControlSection 711 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 16 -MappedSection 712 -MappedChannel TT -MappedFilter ShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build X:\Volumes\RPC1 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 711 -MappedSection 712

nornir-build X:\Volumes\RPC1 AddStos -File X:\Volumes\RPC1\TEM\CMPManualStos\1066-1065_Q.stos -Block TEM -StosGroup CMP -ControlSection 1065 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 16 -MappedSection 1066 -MappedChannel Q -MappedFilter ShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build X:\Volumes\RPC1 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 1065 -MappedSection 1066

nornir-build X:\Volumes\RPC1 AddStos -File X:\Volumes\RPC1\TEM\CMPManualStos\1090-1089_E.stos -Block TEM -StosGroup CMP -ControlSection 1089 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 16 -MappedSection 1090 -MappedChannel E -MappedFilter ShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build X:\Volumes\RPC1 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 1089 -MappedSection 1090

nornir-build X:\Volumes\RPC1 AddStos -File X:\Volumes\RPC1\TEM\CMPManualStos\1132-1131_GFAP.stos -Block TEM -StosGroup CMP -ControlSection 1131 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 16 -MappedSection 1132 -MappedChannel GFAP -MappedFilter ShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build X:\Volumes\RPC1 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 1131 -MappedSection 1132

nornir-build X:\Volumes\RPC1 AddStos -File X:\Volumes\RPC1\TEM\CMPManualStos\1153-1152_TT.stos -Block TEM -StosGroup CMP -ControlSection 1152 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 16 -MappedSection 1153 -MappedChannel TT -MappedFilter ShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build X:\Volumes\RPC1 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 1152 -MappedSection 1153

nornir-build X:\Volumes\RPC1 AddStos -File X:\Volumes\RPC1\TEM\CMPManualStos\1174-1173_Q.stos -Block TEM -StosGroup CMP -ControlSection 1173 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 16 -MappedSection 1174 -MappedChannel Q -MappedFilter ShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build X:\Volumes\RPC1 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 1173 -MappedSection 1174

title Scale CMP 1:16 Slice-to-slice alignments to 1:8
REM nornir-build X:\Volumes\RPC1 ScaleVolumeTransforms -InputGroup CMP -InputDownsample 8 -OutputDownsample 1
nornir-build X:\Volumes\RPC1 ScaleVolumeTransforms -InputGroup CMP -InputDownsample 16 -OutputDownsample 8

title Merge CMP transforms into TEM transforms 
nornir-build X:\Volumes\RPC1 CopyStosGroup -Input CMP -Output Grid -Downsample 8

title SliceToVolume
nornir-build X:\Volumes\RPC1 SliceToVolume -Downsample 8 -InputGroup Grid -OutputGroup SliceToVolume

title Scale Volume Transforms to 1:1
nornir-build X:\Volumes\RPC1 ScaleVolumeTransforms -InputGroup SliceToVolume -InputDownsample 8 -OutputDownsample 1

title CreateVikingXML
nornir-build X:\Volumes\RPC1 CreateVikingXML -OutputFile SliceToVolume -StosGroup SliceToVolume1 -StosMap SliceToVolume
