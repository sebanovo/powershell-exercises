Param(
  [Parameter(Mandatory, HelpMessage = "Please provide a valid path")] # decorador
  [string]$Path = './app',
  [Parameter(Mandatory, HelpMessage = "Please provide a destination path")] # decorador
  [string]$DestinationPath = './'
)
$date = Get-Date -format "yyyy-MM-dd"
Compress-Archive -Path $Path -CompressionLevel 'Fastest' -DestinationPath "$($DestinationPath + 'backup-' + $date)"
Write-Host "Created backup at $($DestinationPath + 'backup-' + $date + '.zip')"