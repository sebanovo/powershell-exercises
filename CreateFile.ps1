Param(
  [Parameter(Mandatory, HelpMessage = "Please provide a valid path")] # decorador
  [string]$Path
)

If (-not $Path -eq '') {
   New-Item -Path $Path
   Write-Host "File created at path $Path"
} Else {
   Write-Error "Path cannot be empty"
} 
