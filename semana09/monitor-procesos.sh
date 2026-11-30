#!/bin/bash
# monitor-procesos.sh - Monitor de procesos
# Fecha: 2026-11-30

set -euo pipefail

echo "=== Monitor de procesos ==="
echo "Usuario: $USER"
echo "Fecha: $(date)"
echo ""
echo "=== Procesos del usuario ordenados por %CPU ==="
ps -u "$USER" -o pid,stat,%cpu,%mem,comm --sort=-%cpu | head -n 20
echo ""

echo "=== Proceso de mayor consumo ==="
ps -u "$USER" -o pid,comm,%cpu --sort=-%cpu | head -n 2 | tail -n 1
echo ""

echo "=== Conteo por estado ==="
ps -u "$USER" -o stat | tail -n +2 | cut -c1 | sort | uniq -c
echo ""
