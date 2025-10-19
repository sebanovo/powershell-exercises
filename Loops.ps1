$count = 0
while ($count -lt 3) {
  Write-Host "Count: $count"
  $count++
}
for ($i = 1; $i -le 5; $i++) {
  Write-Host "Iteration: $i"
}

$fruits = "Apple", "Banana", "Orange"
foreach ($fruit in $fruits) {
  Write-Host "Fruit: $fruit"
}

$inputText = ""
do {
  $inputText = Read-Host "Enter 'exit' to quit"
} while ($inputText -ne "exit")

$number = 0
do {
  $number = Get-Random -Maximum 10
  Write-Host "Generated number: $number"
} until ($number -eq 7)