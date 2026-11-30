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
