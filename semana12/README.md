# Semana 12 - Filtrado, seleccion y agregacion

## Que hace

Realiza seis consultas sobre un archivo CSV
mediante funciones de PowerShell.

## Archivos

- consultas.ps1: script principal.
- datos.csv: diez registros de entrada.
- salida-consultas.txt: resultados.
- README.md: documentacion.

## Como se ejecuta

```bash
pwsh ./consultas.ps1
pwsh ./consultas.ps1 -Csv datos.csv
pwsh ./consultas.ps1 > salida-consultas.txt
```

## Que se aprendio

- Importacion de archivos CSV.
- Conversion de tipos.
- Filtrado y columnas calculadas.
- Agrupacion por categorias.
- Operadores logicos.
- Calculo de estadisticas.

## Que quedo pendiente

Exportar el resumen por categoria utilizando
Export-Csv.
