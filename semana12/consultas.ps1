<#
.SYNOPSIS
Seis consultas sobre datos.csv.

.DESCRIPTION
Filtra, selecciona, agrupa y calcula estadisticas
sobre objetos importados desde un archivo CSV.
#>

param (
    [string]$Csv = "./datos.csv"
)

$datos = Import-Csv $Csv | ForEach-Object {
    $_.Valor = [int]$_.Valor
    $_
}

Write-Output "=== Consultas sobre $Csv ==="
Write-Output "Filas leidas: $($datos.Count)"
Write-Output ""
