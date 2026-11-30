#!/bin/bash
# respaldar-trabajo.sh - Respalda archivos modificados en los ultimos N dias
# Autor: Marcelo Alejandro Arratia Barco
# Fecha: 2026-11-29
# Uso: ./respaldar-trabajo.sh [dias]
# Descripcion: empaqueta archivos recientes, excluyendo temporales
#              y respaldos anteriores.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DIAS="${1:-7}"
DEST="$SCRIPT_DIR/respaldos"
mkdir -p "$DEST"
NOMBRE="respaldo-$(date +%F).tar.gz"
RUTA="$DEST/$NOMBRE"
# Busca los archivos recientes y los empaqueta
cd "$SCRIPT_DIR"

find . -type f -mtime -${DIAS} \
    ! -name "*.tmp" ! -name "*~" ! -path "./respaldos/*" -print0 \
    | tar --null -czf "$RUTA" --files-from=-
