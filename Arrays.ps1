# Declaración de arrays
$names = @("jon", "mark", "james")
$numbers = @(1, 2, 3, 4)

# Mostrar todos los elementos
Write-Output $names

# Mostrar los índices
for ($i = 0; $i -lt $names.Count; $i++) {
  Write-Output "Índice: $i"
}

# Mostrar la cantidad de elementos
Write-Output "Cantidad de elementos: $($names.Count)"

# Mostrar todos los números
Write-Output $numbers

# Último elemento
$longitud = $names.Count
Write-Output "último: $($names[$longitud - 1])"

# Iterar sobre los nombres
foreach ($name in $names) {
  Write-Output "mi nombre es: $name"
}

# Append
$names += "bob"     # equivalente a names[longitud]="bob"
$names += @("bob2", "bob3")  # otra forma

# Mostrar todos los elementos actualizados
Write-Output $names
