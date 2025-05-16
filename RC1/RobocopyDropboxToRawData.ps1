#using module C:\src\git\buildscripts\RC3\siteenums.psm1
begin {
    enum VolumeEnum {
       RPC3;
       RC3;
        }
}

[CmdletBinding(DefaultParameterSetName='SourceTarget')] 
param(
    [Parameter(Mandatory=$false,
               HelpMessage="Source of files",
               ParameterSetName='SourceTarget')]
    [String]
    $Source = "DROPBOX",


    [Parameter(Mandatory=$true,
               HelpMessage="Volume to move",
               ParameterSetName='SourceTarget')]
    [VolumeEnum]
    $Volume,

    [Parameter(Mandatory=$true,
               HelpMessage="Destination UNC to move files to",
               ParameterSetName='SourceTarget')]
    [String]
    $DestinationServer = "SYN3",

    [Parameter(Mandatory=$false,
               HelpMessage="Server to run command from",
               ParameterSetName='SourceTarget')]

    [String]
    $SourceServer = "OPR-Marc-RC2",
    
    [Parameter(Mandatory=$true,
               HelpMessage="username for server connection",
               ParameterSetName='SourceTarget')]

    [String]
    $username = "AD\",

    [Parameter(Mandatory=$false,
               HelpMessage="Section number to move",
               ParameterSetName='Section')]

    [String]
    $section = $null
)


end{

if ($PSCmdlet.ParameterSetName -eq 'SourceTarget')
{
  if ('DROPBOX' -eq $Source) {
    $Source = "D:\DROPBOX\TEMXCopy\RC3"}
  else
  {
    Write-Output "Unknown source"
  }

  if ('RC3' -eq $DestinationServer) {
    $DestinationServer = "\\OpR-Marc-SYN3\Data\RawData\RC3"}
  else
  {
    Write-Output "Unknown DestinationServer"
  }
}

Write-Output "Server: $SourceServer"
$credentials = Get-Credential -Message "Enter Credentials for $SourceServer" -UserName $username
$session = New-PSSession -Computer $SourceServer -Credential $credentials

Invoke-Command -Session $session -ScriptBlock {Register-PSSessionConfiguration -Name RC3_Robocopy -RunAsCredential $using:credentials -Force  -NoServiceRestart}

Remove-PSSession $session

$session = New-PSSession -Computer $SourceServer -Credential $credentials -ConfigurationName RC3_Robocopy

Write-Output "Moving $Source to $DestinationServer"
$cmd = "robocopy $Source $DestinationServer /MOVE /J /E /XX /XN /XO /R:3 /W:1 /MT:8 /COPY:DATSO /DCOPY:DAT /NP /XF ContrastOverrides.txt"
Write-Output "Running command: $cmd"

#Invoke-Command -Session $session -ScriptBlock { & Invoke-Expression "NET USE $using:DestinationServer" }
Invoke-Command -Session $session -ScriptBlock { & New-SmbMapping -RemotePath $using:DestinationServer -RequirePrivacy $false}
$scriptblock = {
    Invoke-Expression -Command "robocopy $Source $DestinationServer /MOVE /J /E /XX /XN /XO /R:3 /W:1 /MT:8 /COPY:DATSO /DCOPY:DAT /NP /XF ContrastOverrides.txt"
   }
Write-Output "Script Block: $scriptblock"
#$results = Invoke-Command -Session $session -ScriptBlock $scriptblock 
Invoke-Command -Session $session -ScriptBlock { & Invoke-Expression "$using:cmd" }
Write-Output $results

Invoke-Command -Session $session -ScriptBlock {Unregister-PSSessionConfiguration -Name RC3_Robocopy -RunAsCredential $credentials -Force -NoServiceRestart}
Remove-PSSession $session
}