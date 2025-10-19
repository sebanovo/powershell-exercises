# sumar 2 números
function Add-Numbers {
  param (
    [int]$a,
    [int]$b
  )
  $sum = $a + $b
  return $sum
  Write-Host "This line will not be executed." # This line is after the return and won't run.
}

$result = Add-Numbers -a 5 -b 3
Write-Host $result 