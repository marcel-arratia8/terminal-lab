#!/bin/bash
# gestor-tareas.sh - Menu principal

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DATOS="$SCRIPT_DIR/datos/tareas.csv"

if [[ ! -f "$DATOS" ]]; then
    mkdir -p "$SCRIPT_DIR/datos"
    echo "id,descripcion,estado,fecha" > "$DATOS"
fi

source "$SCRIPT_DIR/lib/validaciones.sh"
source "$SCRIPT_DIR/lib/tareas.sh"

while true; do
    echo ""
    echo "1) Listar"
    echo "2) Agregar"
    echo "3) Completar"
    echo "4) Eliminar"
    echo "5) Salir"

    read -rp "Opcion: " op

    case "$op" in
        1) listar_tareas ;;
        2) agregar_tarea || true ;;
        3) completar_tarea || true ;;
        4) eliminar_tarea || true ;;
        5) echo "Hasta luego."; exit 0 ;;
        *) echo "Opcion invalida: $op" >&2 ;;
    esac
done
