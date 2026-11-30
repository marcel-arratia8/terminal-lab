# Semana 11 - El modelo de objetos

## Que hace

Convierte registros de acceso web en objetos con
propiedades IP, Hora, Recurso, Estado y Bytes.

Analiza las IP mas frecuentes, codigos HTTP,
errores 500, hora pico y trafico total.

## Archivos

- analizar-datos.ps1: script principal.
- acceso.log: registro de 15 peticiones.
- reporte-ps.txt: reporte generado.
- README.md: documentacion.

## Como se ejecuta

```bash
pwsh ./analizar-datos.ps1
pwsh ./analizar-datos.ps1 -Log acceso.log
pwsh ./analizar-datos.ps1 > reporte-ps.txt
```

## Que se aprendio

- Creacion de objetos con PSCustomObject.
- Expresiones regulares y Matches.
- Conversion de tipos.
- Group-Object y Sort-Object.
- Where-Object y Measure-Object.

## Que quedo pendiente

Exportar e importar objetos mediante Export-Csv
e Import-Csv.
