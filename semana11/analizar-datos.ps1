<#
.SYNOPSIS
Analisis de registros de acceso web usando objetos.

.DESCRIPTION
Convierte cada linea del registro en un objeto
con propiedades IP, Hora, Recurso, Estado y Bytes.
#>

param (
    [string]$Log = "acceso.log"
)

Write-Output "=== Analisis de $Log ==="
Write-Output ""
$registros = Get-Content $Log | ForEach-Object {
    if ($_ -match '(\S+) .*\[.*?:(\d\d):.*\] "\S+ (\S+) .*?" (\d+) (\d+)') {
        [PSCustomObject]@{
            IP      = $Matches[1]
            Hora    = $Matches[2]
            Recurso = $Matches[3]
            Estado  = [int]$Matches[4]
            Bytes   = [int]$Matches[5]
        }
    }
}

Write-Output "Registros leidos: $($registros.Count)"
Write-Output ""
Write-Output "=== Top 5 IP con mas peticiones ==="

$registros |
    Group-Object IP |
    Sort-Object Count -Descending |
    Select-Object -First 5 Count, Name |
    Format-Table -AutoSize | Out-String | Write-Output

Write-Output "=== Conteo por codigo de estado ==="

$registros |
    Group-Object Estado |
    Sort-Object Name |
    Select-Object Name, Count |
    Format-Table -AutoSize | Out-String | Write-Output
