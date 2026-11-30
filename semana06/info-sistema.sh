#!/bin/bash
# info-sistema.sh - Reporte del sistema
# Fecha: 2026-11-29
# Uso: ./info-sistema.sh [-u] [-d] [-h]

set -euo pipefail

uso() {
    echo "Uso: $0 [-u] [-d] [-h]" >&2
    echo "Sin argumentos: resumen general" >&2
    echo "-u: datos del usuario" >&2
    echo "-d: uso de disco" >&2
    echo "-h: muestra esta ayuda" >&2
    exit 2
}

if [[ "${1:-}" == "-h" ]]; then
    uso
fi
