# Semana 13 - Archivos, providers y datos

## Que hace

Genera 50 archivos de prueba, los clasifica por
extension y exporta un resumen en CSV.

## Archivos

- organizar-archivos.ps1: script principal.
- resumen.csv: resumen por categoria.
- README.md: documentacion.
- mezcla/: archivos generados.
- organized/: archivos clasificados.

## Como se ejecuta

```bash
pwsh ./organizar-archivos.ps1 -SoloGenerar
pwsh ./organizar-archivos.ps1 -WhatIf
pwsh ./organizar-archivos.ps1
```

## Que se aprendio

- CmdletBinding y SupportsShouldProcess.
- Simulacion mediante WhatIf.
- PSScriptRoot y Join-Path.
- Clasificacion mediante Group-Object y switch.
- Exportacion mediante Export-Csv.
- Set-StrictMode.

## Que quedo pendiente

Aceptar extensiones mediante parametros.

## Nota

Los archivos JPG son ficticios y no son imagenes reales.
