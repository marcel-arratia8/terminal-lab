<#
.SYNOPSIS
Organiza archivos por extension.

.DESCRIPTION
Genera 50 archivos de prueba, los clasifica
y exporta un resumen en CSV.
#>

[CmdletBinding(SupportsShouldProcess)]
param (
    [switch]$SoloGenerar
)

Set-StrictMode -Version Latest

$Base = $PSScriptRoot
$Mezcla = Join-Path $Base "mezcla"
$Dest = Join-Path $Base "organized"

if (-not $WhatIfPreference) {

    if (Test-Path $Mezcla) {
        Remove-Item $Mezcla -Recurse -Force
    }

    New-Item -ItemType Directory -Path $Mezcla | Out-Null

    1..10 | ForEach-Object {
        New-Item -ItemType File -Path "$Mezcla/script$_.sh" -Value "# script $_" -Force | Out-Null
        New-Item -ItemType File -Path "$Mezcla/nota$_.txt" -Value "nota $_" -Force | Out-Null
        New-Item -ItemType File -Path "$Mezcla/foto$_.jpg" -Value "jpg $_" -Force | Out-Null
        New-Item -ItemType File -Path "$Mezcla/evento$_.log" -Value "log $_" -Force | Out-Null
        New-Item -ItemType File -Path "$Mezcla/doc$_.md" -Value "# doc $_" -Force | Out-Null
    }
}

if (-not (Test-Path $Mezcla)) {
    Write-Output "Primero ejecuta el script con -SoloGenerar."
    return
}

Write-Output "Archivos disponibles: $(@(Get-ChildItem $Mezcla -File).Count)"

if ($SoloGenerar) {
    return
}
$categorias = "scripts", "documentos", "imagenes", "registros", "otros"

foreach ($categoria in $categorias) {
    New-Item -ItemType Directory -Force `
        -Path (Join-Path $Dest $categoria) | Out-Null
}

Get-ChildItem $Mezcla -File |
    Group-Object Extension |
    ForEach-Object {
        $ext = $_.Name

        $destino = switch ($ext) {
            ".sh"  { "$Dest/scripts" }
            ".txt" { "$Dest/documentos" }
            ".md"  { "$Dest/documentos" }
            ".jpg" { "$Dest/imagenes" }
            ".png" { "$Dest/imagenes" }
            ".log" { "$Dest/registros" }
            default { "$Dest/otros" }
        }

        if ($PSCmdlet.ShouldProcess("$($_.Count) archivos $ext", "Mover a $destino")) {
            $_.Group | Move-Item -Destination $destino -Force
        }
    }
    if ($PSCmdlet.ShouldProcess("resumen.csv", "Exportar resumen")) {

    $resumen = Get-ChildItem $Dest -Directory |
        Select-Object `
        @{Name='Categoria'; Expression={$_.Name}},
        @{Name='Cantidad'; Expression={(Get-ChildItem $_.FullName -File | Measure-Object).Count}},
        @{Name='Bytes'; Expression={(Get-ChildItem $_.FullName -File | Measure-Object Length -Sum).Sum}}

    $resumen | Export-Csv -Path (Join-Path $Base "resumen.csv") -NoTypeInformation

    $resumen |
        Format-Table -AutoSize | Out-String | Write-Output

    Write-Output "Resumen escrito en resumen.csv"
}
