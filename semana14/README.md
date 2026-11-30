# Semana 14 - Procesos y control de la salida

## Que hace

Monitorea procesos, analiza el consumo de memoria,
cuenta instancias de programas y ejecuta consultas
en segundo plano.

## Archivos

- monitor-procesos.ps1: script principal.
- procesos.csv: reporte generado.
- README.md: documentacion.

## Como se ejecuta

```bash
pwsh ./monitor-procesos.ps1
pwsh ./monitor-procesos.ps1 -Top 5
pwsh ./monitor-procesos.ps1 -Salida otro-reporte.csv
```

## Regla importante

Nunca utilizar Format-Table antes de Export-Csv.

## Que se aprendio
s
- Get-Process y propiedades calculadas.
- Agrupacion de procesos.
- Start-Job y Wait-Job.
- Receive-Job y Remove-Job.
- Separacion de datos y presentacion.

## Que quedo pendiente

Agregar un parametro MinMemMB para filtrar procesos
segun su consumo de memoria.
