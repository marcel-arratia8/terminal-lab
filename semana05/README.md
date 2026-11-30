# Semana 05 - Busqueda, archivado y entorno propio

## Que hace

`respaldar-trabajo.sh` busca archivos modificados en los ultimos N dias (7 por defecto), los empaqueta en respaldos/ e informa cuantos archivos respaldo y cuanto pesa el paquete.

Excluye archivos temporales y respaldos anteriores.

## Archivos

- `respaldar-trabajo.sh` - script principal.
- `bashrc-fragmento.txt` - configuracion del PATH.
- `datos/` - archivos de prueba.
- `respaldos/` - paquetes generados (no se versionan).
- `README.md` - documentacion.

## Como se ejecuta

```bash
cd semana05
chmod +x respaldar-trabajo.sh
./respaldar-trabajo.sh
./respaldar-trabajo.sh 30
respaldar-trabajo 7
```

## Que se aprendio

- Busqueda con find por tipo y fecha.
- Exclusiones mediante !.
- Uso de -print0 y tar --null.
- Compresion con tar -czf.
- Uso de BASH_SOURCE y dirname.
- Instalacion de comandos propios en ~/bin.
- Configuracion persistente del PATH.

## Que quedo pendiente

Extension opcional: eliminar automaticamente respaldos de mas de 30 dias.
