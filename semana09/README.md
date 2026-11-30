# Semana 09 - Procesos y senales

## Que hace

Monitoriza los procesos del usuario, ordena por
consumo de CPU y cuenta los procesos por estado.

Tambien crea y termina un proceso de prueba mediante
SIGTERM y SIGKILL.

## Archivos

- monitor-procesos.sh: script principal.
- reporte-ejemplo.txt: reporte generado.
- README.md: documentacion.

## Como se ejecuta

```bash
./monitor-procesos.sh
./monitor-procesos.sh > reporte-ejemplo.txt
```

## Que se aprendio

- Procesos, PID y PPID.
- Monitorizacion mediante ps.
- Estados de los procesos.
- Ejecucion en segundo plano.
- Senales SIGTERM y SIGKILL.
- Uso de kill, jobs y wait.

## Que quedo pendiente

Implementar trap para gestionar interrupciones
y limpiar procesos de prueba.
