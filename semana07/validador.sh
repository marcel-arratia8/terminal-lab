#!/bin/bash
# validador.sh - Valida una ruta
# Fecha: 2026-11-29
# Codigos: 0 exito, 1 no existe, 2 uso incorrecto,
#          3 sin lectura, 4 tipo desconocido.

set -euo pipefail

uso() {
    echo "Uso: $0 <ruta>" >&2
    exit 2
}

# Exige exactamente un argumento
[[ $# -eq 1 ]] || uso

RUTA="$1"
# Comprobar enlace simbolico
if [[ -L "$RUTA" ]]; then
    echo "Es enlace simbolico: $RUTA"
    ls -l "$RUTA"
    exit 0
fi

# Comprobar existencia
if [[ ! -e "$RUTA" ]]; then
    echo "No existe: $RUTA" >&2
    exit 1
fi

# Comprobar directorio
if [[ -d "$RUTA" ]]; then
    echo "Es directorio: $RUTA"
    ls -ld "$RUTA"
    exit 0
fi

# Comprobar archivo regular
if [[ -f "$RUTA" ]]; then
    echo "Es archivo regular: $RUTA"

    if [[ ! -r "$RUTA" ]]; then
        echo "Sin permiso de lectura: $RUTA" >&2
        exit 3
    fi

    ls -l "$RUTA"
    wc -l "$RUTA"
    [[ -s "$RUTA" ]] || echo "(archivo vacio)"
    exit 0
fi

echo "Tipo desconocido: $RUTA" >&2
exit 4
