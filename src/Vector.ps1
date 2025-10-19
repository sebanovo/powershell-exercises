# Ordenamiento burbuja
function Get-Bubble-Sort {
  param([ref]$ar)

  $n = $ar.Value.Count

  for ($i = 0; $i -lt $n - 1; $i++) {
    for ($j = 0; $j -lt $n - $i - 1; $j++) {
      if ($ar.Value[$j] -gt $ar.Value[$j + 1]) {
        $temp = $ar.Value[$j]
        $ar.Value[$j] = $ar.Value[$j + 1]
        $ar.Value[$j + 1] = $temp
      }
    }
  }
}

$ar = @(5, 3, 8, 1, 4)
Get-Bubble-Sort ([ref]$ar)
Write-Output $ar 