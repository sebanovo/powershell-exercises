# Calcular el factorial de un número n!
function Get-Factorial-Iterativo() {
  param(

    [int]$n
  )
  $f = 1
  for ($i = 1; $i -le $n; $i++) {
    $f = $($f * $i)
  }
  return $f
}

# for ($i = 0; $i -le 10; $i++) {
#   Write-Host "$i! = $(Get-Factorial-Iterativo $i)"
# }

function Get-Factorial-Recursivo() {
  param(
    [int]$n
  )
  if ($n -eq 0 -or $n -eq 1) {
    return 1
  }
  else {
    return $($n * $(Get-Factorial-Recursivo $($n - 1)))
  }
}

# for ($i = 0; $i -le 10; $i++) {
#   Write-Host "$i! = $(Get-Factorial-Recursivo $i)"
# }

# Calcular el fibonacci de un número fibonacci(n)
function Get-Fibonacci-Iterativo() {
  param(
    [int]$n
  )
  $fibb = @(0, 1)
  if ($n -eq 1) {
    return $fibb[0]
  }
  if ($n -eq 2) {
    return $fibb[1]
  }
  for ($i = 2; $i -lt $n; $i++) {
    # $fibb[$i] += $($fibb[$($i - 1)] + $fibb[$($i - 2)])
    $fibb += $fibb[$i - 1] + $fibb[$i - 2]
  }
  return $fibb[$($n - 1)]
}

# for ($i = 1; $i -le 10; $i++) {
#   Write-Host "$i = $(Get-Fibonacci-Iterativo $i)"
# }

function Get-Fibonacci-Recursivo() {
  param(
    [int]$n
  )
  if ($n -eq 1) {
    return 0
  }
  if ($n -eq 2) {
    return 1
  }
  return $(Get-Fibonacci-Recursivo $($n - 1)) + $(Get-Fibonacci-Recursivo $($n - 2))
}

# for ($i = 1; $i -le 10; $i++) {
#   Write-Host "$i = $(Get-Fibonacci-Recursivo $i)"
# }

# función para invertir un número
function Get-Invertir() {
  param(
    [int]$n
  )

  $result = 0
  while ($n -gt 0) {
    $digit = $n % 10
    $result = $result * 10 + $digit 
    $n = $n / 10
  }
  return $result
}

# Write-Host $(Get-Invertir 12345)

# función para sumar los digitos pares de un número
function Invoke-Sumar-Digitos() {
  param(
    [int]$n
  )

  $suma = 0
  while ($n -gt 0) {
    $digit = $n % 10
    $suma = $suma + $digit
    $n = $n / 10
  }
  return $suma
}

# Write-Host $(Invoke-Sumar-Digitos 12345)

function Invoke-Sumar-Digitos-Pares() {
  param(
    [int]$n
  )

  $suma = 0
  while ($n -gt 0) {
    $digit = $n % 10
    if ($digit % 2 -eq 0) {
      $suma = $suma + $digit
    }
    $n = $n / 10
  }
  return $suma
}

# Write-Host $(Invoke-Sumar-Digitos-Pares 12345)

function Invoke-Sumar-Digitos-Impares() {
  param(
    [int]$n
  )

  $suma = 0
  while ($n -gt 0) {
    $digit = $n % 10
    if ($digit % 2 -ne 0) {
      $suma = $suma + $digit
    }
    $n = $n / 10
  }
  return $suma
}

# Write-Host $(Invoke-Sumar-Digitos-Impares 12345)

function Get-Menor-Digito() {
  param(
    [int]$n
  )

  $menor = $n % 10
  while ($n -gt 0) {
    $actual = $n % 10
    if ($actual -lt $menor) {
      $menor = $actual
    }
    $n = $n / 10
  }
  return $menor
}

# Write-Host $(Get-Menor-Digito 12345)

function Get-Mayor-Digito() {
  param(
    [int]$n
  )

  $mayor = $n % 10
  while ($n -gt 0) {
    $actual = $n % 10
    if ($actual -gt $mayor) {
      $mayor = $actual
    }
    $n = $n / 10
  }
  return $mayor
}

# Write-Host $(Get-Mayor-Digito 12345)

function Remove-Digitos-Pares() {
  param(
    [int]$n
  )

  $result = 0
  while ($n -gt 0) {
    $digit = $n % 10
    if ($digit % 2 -ne 0) {
      $result = $result * 10 + $digit
    }
    $n = $n / 10
  }
  return $(Get-Invertir $result)
}

# Write-Host $(Remove-Digitos-Pares 12345)

function Remove-Digitos-Impares() {
  param(
    [int]$n
  )

  $result = 0
  while ($n -gt 0) {
    $digit = $n % 10
    if ($digit % 2 -eq 0) {
      $result = $result * 10 + $digit
    }
    $n = $n / 10
  }
  return $(Get-Invertir $result)
}

# Write-Host $(Remove-Digitos-Impares 12345)

function Get-Repetir-Numero() {
  param(
    [int]$n,
    [int]$veces
  )

  $result = 0
  while ($n -gt 0) {
    $digit = $n % 10
    for ($i = 0; $i -lt $veces; $i++) {
      $result = $result * 10 + $digit
    }
    $n = $n / 10
  }
  return $(Get-Invertir $result)
}

# Write-Host $(Get-Repetir-Numero -n 123 -veces 2)

# ordenar un número por burbuja
function Get-Burbujear() {
  param([ref][int]$x)
  if ($x.Value -lt 10) {
    return
  }
  $d = $x.Value % 10 
  $x.Value = [math]::Floor($x.Value / 10)
  Get-Burbujear $x

  if ($x.Value % 10 -le $d) {
    $x.Value = $x.Value * 10 + $d
  }
  else {
    $z = $x.Value % 10 
    $x.Value = [math]::Floor($x.Value / 10)
    $x.Value = ($x.Value * 10 + $d) * 10 + $z
  }
}
function Get-Bubble-Sort() {
  param([ref][int]$x)
  if ($x.Value -lt 10) {
    return
  }
  Get-Burbujear $x
  $ultimoDigito = $x.Value % 10
  $x.Value = [math]::Floor($x.Value / 10)
  Get-Bubble-Sort $x
  $x.Value = $x.Value * 10 + $ultimoDigito
}

$x = 12345
Get-Bubble-Sort ([ref]$x)
Write-Host $x

