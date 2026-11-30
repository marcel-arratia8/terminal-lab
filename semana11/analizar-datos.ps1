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
