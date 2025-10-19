(Get-Content .env | Where-Object { $_ -match '^SHELL=' }) -replace '^SHELL=', ''
