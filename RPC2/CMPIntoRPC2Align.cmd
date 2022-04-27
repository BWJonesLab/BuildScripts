
REM Be sure to adjust the downsample level to match the level used to align the CMP and TEM images. 
title Create CMP Slice-to-slice alignment Group
nornir-build W:\Volumes\RPC2 CreateStosGroup -StosGroup CMP -Downsample 8
nornir-build W:\Volumes\RPC2 CreateStosGroup -StosGroup CMP -Downsample 16
title TODO: Add .stos transforms to the Slice-to-slice alignment group

REM ###################################################################
REM This is the template for .stos files.  Add one for each CMP section:
REM nornir-build %1 W:\Volumes\RPC2 AddStos -File <path> -Block TEM -StosGroup CMP -ControlSection <#> -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 8 -MappedSection <#> -MappedChannel <ProbeName> -MappedFilter ShadingCorrected -MappedDownsample 1 -Type Grid
REM nornir-build W:\Volumes\RPC2 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 440 -MappedSection 439
REM ###################################################################

nornir-build W:\Volumes\RPC2 AddStos -File W:\Volumes\RPC2\TEM\CMPManualStos\708-709_G.stos -Block TEM -StosGroup CMP -ControlSection 708 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 16 -MappedSection 709 -MappedChannel G -MappedFilter InvertedLeveledShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build W:\Volumes\RPC2 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 708 -MappedSection 709

nornir-build W:\Volumes\RPC2 AddStos -File W:\Volumes\RPC2\TEM\CMPManualStos\731-732_yy.stos -Block TEM -StosGroup CMP -ControlSection 731 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 16 -MappedSection 732 -MappedChannel yy -MappedFilter InvertedLeveledShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build W:\Volumes\RPC2 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 731 -MappedSection 732

nornir-build W:\Volumes\RPC2 AddStos -File W:\Volumes\RPC2\TEM\CMPManualStos\918-920_E.stos -Block TEM -StosGroup CMP -ControlSection 918 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 16 -MappedSection 920 -MappedChannel E -MappedFilter InvertedLeveledShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build W:\Volumes\RPC2 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 918 -MappedSection 920

nornir-build W:\Volumes\RPC2 AddStos -File W:\Volumes\RPC2\TEM\CMPManualStos\942-943_G.stos -Block TEM -StosGroup CMP -ControlSection 942 -ControlChannel TEM -ControlFilter Leveled -ControlDownsample 16 -MappedSection 943 -MappedChannel G -MappedFilter InvertedLeveledShadingCorrected -MappedDownsample 1 -Type Grid
nornir-build W:\Volumes\RPC2 AddToStosMap -Block TEM -Name FinalStosMap -ControlSection 942 -MappedSection 943

REM ########################################################################################################
REM If .stos files were not made with a consistent downsample level, ie. some at 8 and others at 16, or if 
REM they were registered at a resolution lower than our highest resolution TEM alignment we need to scale 
REM them to the same size as the highest resolution output of our TEM alignment.
REM ########################################################################################################

title Scale CMP 1:16 Slice-to-slice alignments to 1:8
nornir-build W:\Volumes\RPC2 ScaleVolumeTransforms -InputGroup CMP -InputDownsample 8 -OutputDownsample 1
nornir-build W:\Volumes\RPC2 ScaleVolumeTransforms -InputGroup CMP -InputDownsample 16 -OutputDownsample 8

REM ############################################################################################
REM Then we copy the CMP stos transforms into the final level of TEM stos-grid alignment output.
REM Once they are placed in the same StosGroup the stos transforms are all treated identically
REM by the scripts, TEM or CMP
REM ############################################################################################
title Merge CMP transforms into TEM transforms 
nornir-build W:\Volumes\RPC2 CopyStosGroup -Input CMP -Output Grid -Downsample 8

REM ##########################################################################
REM These lines should match the normal TEMAlign.cmd without CMP data.  We are 
REM Scaling transforms to full resolution and preparing the meta-data needed 
REM for viewing.
REM ##########################################################################
title SliceToVolume
nornir-build W:\Volumes\RPC2 SliceToVolume -Downsample 8 -InputGroup Grid -OutputGroup SliceToVolume

title Scale Volume Transforms to 1:1
nornir-build W:\Volumes\RPC2 ScaleVolumeTransforms -InputGroup SliceToVolume -InputDownsample 8 -OutputDownsample 1

title CreateVikingXML
nornir-build W:\Volumes\RPC2 CreateVikingXML -OutputFile SliceToVolume -StosGroup SliceToVolume1 -StosMap SliceToVolume
