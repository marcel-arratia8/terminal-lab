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
    Write-Output "=== Proceso con mas memoria ==="

$procs |
    Sort-Object MemMB -Descending |
    Select-Object -First 1 |
    Format-Table -AutoSize | Out-String | Write-Output

Write-Output "=== Programas con mas instancias ==="

$procs |
    Group-Object ProcessName |
    Sort-Object Count -Descending |
    Select-Object -First $Top Count, Name |
    Format-Table -AutoSize | Out-String | Write-Output
    Write-Output "=== Consulta en segundo plano ==="

$job = Start-Job -ScriptBlock {
    (Get-Process).Count
}

Wait-Job $job | Out-Null

$conteo = Receive-Job $job

Remove-Job $job

Write-Output "Procesos contados en el job: $conteo"
Write-Output ""
$procs |
    Sort-Object MemMB -Descending |
    Select-Object Id, ProcessName, CPU, MemMB |
    Export-Csv -Path (Join-Path $PSScriptRoot $Salida) -NoTypeInformation

Write-Output "Exportado a $Salida ($($procs.Count) filas)"
