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
    $SourceServer = "OPR-Marc-RC2",
    
    [Parameter(Mandatory=$false,
               HelpMessage="username for server connection",
               ParameterSetName='SourceTarget')]

    [String]
    $username = "AD\u0490822"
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
    $Destination = "\\OpR-Marc-SYN3\Data\RawData\RC3"}
  else
  {
    Write-Output "Unknown destination"
  }
}

Write-Output "Server: $SourceServer"
$credentials = Get-Credential -Message "Enter Credentials for $SourceServer" -UserName $username
$session = New-PSSession -Computer $SourceServer -Credential $credentials

Invoke-Command -Session $session -ScriptBlock {Register-PSSessionConfiguration -Name RC3_Robocopy -RunAsCredential $using:credentials -Force  -NoServiceRestart}

Remove-PSSession $session

$session = New-PSSession -Computer $SourceServer -Credential $credentials -ConfigurationName RC3_Robocopy

Write-Output "Moving $Source to $Destination"
$cmd = "robocopy $Source $Destination /MOVE /J /E /XX /XN /XO /R:3 /W:1 /MT:8 /COPY:DATSO /DCOPY:DAT /XF /NP ContrastOverrides.txt"
Write-Output "Running command: $cmd"

#Invoke-Command -Session $session -ScriptBlock { & Invoke-Expression "NET USE $using:Destination" }
Invoke-Command -Session $session -ScriptBlock { & New-SmbMapping -RemotePath $using:Destination -RequirePrivacy $false}
$scriptblock = {
    Invoke-Expression -Command "robocopy $Source $Destination /MOVE /J /E /XX /XN /XO /R:3 /W:1 /MT:8 /COPY:DATSO /DCOPY:DAT /XF /NP ContrastOverrides.txt"
   }
Write-Output "Script Block: $scriptblock"
#$results = Invoke-Command -Session $session -ScriptBlock $scriptblock 
Invoke-Command -Session $session -ScriptBlock { & Invoke-Expression "$using:cmd" }
Write-Output $results

Invoke-Command -Session $session -ScriptBlock {Unregister-PSSessionConfiguration -Name RC3_Robocopy -RunAsCredential $credentials -Force -NoServiceRestart}
Remove-PSSession $session