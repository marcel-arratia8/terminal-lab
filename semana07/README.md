# Semana 07 - Bash: condicionales

## Que hace

validador.sh identifica el tipo de una ruta y
comprueba sus permisos y contenido.

probar.sh ejecuta automaticamente siete casos de prueba.

## Archivos

- validador.sh: script principal.
- probar.sh: ejecutor de pruebas.
- casos-prueba.md: tabla de casos.
- datos/: archivos de prueba.
- README.md: documentacion.

## Como se ejecuta

```bash
./validador.sh datos/archivo.txt
./probar.sh
```

## Codigos de salida

- 0: exito.
- 1: ruta inexistente.
- 2: uso incorrecto.
- 3: sin permiso de lectura.
- 4: tipo desconocido.

## Que se aprendio

- Condicionales y operadores logicos.
- Validacion de archivos y directorios.
- Funciones, local y shift.
- Automatizacion de pruebas.
- Codigos de salida.

## Que quedo pendiente

Aceptar varias rutas en una sola ejecucion.
