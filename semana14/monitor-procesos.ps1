<#
.SYNOPSIS
Monitor de procesos del sistema.

.DESCRIPTION
Analiza el consumo de memoria, cuenta procesos
y exporta los resultados a CSV.
#>

[CmdletBinding()]
param (
    [int]$Top = 10,
    [string]$Salida = "procesos.csv"
)

Set-StrictMode -Version Latest

$procs = Get-Process | Select-Object Id, ProcessName, CPU, @{
    Name = 'MemMB'
    Expression = { [math]::Round($_.WorkingSet64 / 1MB, 1) }
}

Write-Output "=== $Top procesos con mas memoria ==="

$procs |
    Sort-Object MemMB -Descending |
    Select-Object -First $Top |
    Format-Table -AutoSize | Out-String | Write-Output
