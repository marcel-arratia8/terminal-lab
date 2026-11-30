<#
.SYNOPSIS
Gestor de tareas con menu interactivo.

.DESCRIPTION
Gestiona tareas almacenadas en un archivo CSV
mediante el modulo lib/Tareas.psm1.

.PARAMETER Ruta
Ruta al archivo CSV de tareas.

.EXAMPLE
pwsh ./gestor-tareas.ps1

.EXAMPLE
pwsh ./gestor-tareas.ps1 -Ruta datos/otras-tareas.csv
#>

[CmdletBinding()]
param (
    [string]$Ruta = (Join-Path $PSScriptRoot "datos/tareas.csv")
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Import-Module (Join-Path $PSScriptRoot "lib/Tareas.psm1") -Force

if (-not (Test-Path $Ruta)) {
    $carpeta = Split-Path $Ruta -Parent

    if ($carpeta) {
        New-Item -ItemType Directory -Force -Path $carpeta | Out-Null
    }

    "Id,Descripcion,Estado,Fecha" | Set-Content $Ruta
}

while ($true) {
    Write-Output ""
    Write-Output "=== GESTOR DE TAREAS ==="
    Write-Output "1) Listar"
    Write-Output "2) Agregar"
    Write-Output "3) Completar"
    Write-Output "4) Eliminar"
    Write-Output "5) Salir"

    $op = Read-Host "Opcion"

    try {
        switch ($op) {
            "1" {
                Get-Tareas -Ruta $Ruta
            }
            "2" {
                $d = Read-Host "Descripcion"
                Add-Tarea -Descripcion $d -Ruta $Ruta
            }
            "3" {
                $i = Read-Host "Id"
                Set-TareaEstado -Id $i -Estado completada -Ruta $Ruta
            }
            "4" {
                $i = Read-Host "Id"
                Remove-Tarea -Id $i -Ruta $Ruta
            }
            "5" {
                Write-Output "Hasta luego."
                exit 0
            }
            default {
                Write-Warning "Opcion desconocida: $op"
            }
        }
    }
    catch {
        Write-Warning $_.Exception.Message
    }
}
