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
function Get-SobreUmbral {
    param ([int]$Umbral = 100)

    $datos |
        Where-Object Valor -gt $Umbral |
        Select-Object Nombre, Categoria, Valor
}

function Get-ConColumnaCalculada {
    $datos | Select-Object Nombre, Valor, @{
        Name = 'Doble'
        Expression = { $_.Valor * 2 }
    }
}

Write-Output "=== 1. Filas con Valor mayor que 100 ==="

Get-SobreUmbral |
    Format-Table -AutoSize | Out-String | Write-Output

Write-Output "=== 2. Proyeccion con columna calculada ==="

Get-ConColumnaCalculada |
    Format-Table -AutoSize | Out-String | Write-Output
