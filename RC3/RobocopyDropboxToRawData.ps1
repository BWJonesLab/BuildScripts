[CmdletBinding(DefaultParameterSetName='SourceTarget')] 

param(
    [Parameter(Mandatory=$false,
               HelpMessage="Source of files",
               ParameterSetName='SourceTarget')]
    [String]
    $Source = "DROPBOX",
    [Parameter(Mandatory=$false,
               HelpMessage="Destination to move files to",
               ParameterSetName='SourceTarget')]
    [String]
    $Destination = "RC3",
    [Parameter(Mandatory=$false,
               HelpMessage="Server to run command from",
               ParameterSetName='SourceTarget')]
    [String]
    $Server = "OPR-Marc-RC2"

) 

if ($PSCmdlet.ParameterSetName -eq 'SourceTarget')
{
  if ('DROPBOX' -eq $Source) {
    $Source = "D:\DROPBOX\TEMXCopy\RC3"}
  else
  {
    Write-Output "Unknown source"
  }

  if ('RC3' -eq $Destination) {
    $Destination = "\\OpR-Marc-SYN3\data\RawData\RC3"}
  else
  {
    Write-Output "Unknown destination"
  }
}

Write-Output "Server: $Server"
$session = New-PSSession -Computer $Server -Credential ad\u0490822

Invoke-Command -Session $session -ScriptBlock {Register-PSSessionConfiguration -Name RC3_Robocopy -RunAsCredential ad\u0490822 -Force}

Remove-PSSession $session

$session = New-PSSession -Computer $Server -Credential ad\u0490822 -ConfigurationName RC3_Robocopy

Write-Output "Moving $Source to $Destination"
$cmd = "robocopy $Source $Destination /MOVE /J /E /XX /XN /XO /R:3 /W:1 /MT:8 /COPY:DATSO /DCOPY:DAT /XF /NP ContrastOverrides.txt"
Write-Output "Running command: $cmd"

Invoke-Command -Session $session -ScriptBlock { & Invoke-Expression "NET USE $using:Destination" }
$scriptblock = {Invoke-Expression -Command "robocopy $Source $Destination /MOVE /J /E /XX /XN /XO /R:3 /W:1 /MT:8 /COPY:DATSO /DCOPY:DAT /XF /NP ContrastOverrides.txt"}
Write-Output "Script Block: $scriptblock"
#$results = Invoke-Command -Session $session -ScriptBlock $scriptblock 
Invoke-Command -Session $session -ScriptBlock { & Invoke-Expression "$using:cmd" }
Write-Output $results
Remove-PSSession $session