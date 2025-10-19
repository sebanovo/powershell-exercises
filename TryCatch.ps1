Try {
  Get-Content './file.txt' -ErrorAction Stop
} Catch  {
  Write-Host "Something else went wrong: $($_.exception.message)"
}