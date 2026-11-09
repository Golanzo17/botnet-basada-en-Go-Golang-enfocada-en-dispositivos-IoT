#!/usr/bin/env bash
# ==============================================================================
# Script de Automatización de Benchmark Completo en C (Mirai Ref)
# Ejecuta 5 repeticiones de 10 segundos para cada combinación de Arch y RAM:
#   - Arquitecturas: bot_amd64, bot_armv7, bot_mips
#   - Memorias: 32, 64, 128, 256 MB
#   - Total: 3 * 4 * 5 = 60 corridas
# ==============================================================================

set -u
set -o pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export BENCHMARK_DURATION=10
export BENCHMARK_IDLE=2
export BENCHMARK_UCA=4000

ARCHS=("bot_amd64" "bot_armv7" "bot_mips")
MEMS=("32" "64" "128" "256")
REPS=5

TOTAL_RUNS=$(( ${#ARCHS[@]} * ${#MEMS[@]} * REPS ))
CURRENT_RUN=0

echo "=============================================================================="
echo " INICIANDO MATRIZ COMPLETA DE BENCHMARKS C (4000 UCA - 10s por prueba)"
echo " Total de corridas a ejecutar: ${TOTAL_RUNS}"
echo "=============================================================================="

for arch in "${ARCHS[@]}"; do
    for mem in "${MEMS[@]}"; do
        for rep in $(seq 1 "${REPS}"); do
            CURRENT_RUN=$((CURRENT_RUN + 1))
            echo ""
            echo "------------------------------------------------------------------------------"
            echo " [PROGRESO: ${CURRENT_RUN}/${TOTAL_RUNS}] Arquitectura: ${arch} | Memoria: ${mem}MB | Repetición: ${rep}/${REPS}"
            echo "------------------------------------------------------------------------------"
            
            "${REPO_ROOT}/ejecutar_prueba_c.sh" "${arch}" "${mem}"
            
            # Pequeña pausa entre corridas para estabilizar buffers de red y cgroups
            sleep 1
        done
    done
done

echo ""
echo "=============================================================================="
echo " [OK] Matriz completa de pruebas finalizada exitosamente."
echo " Todos los archivos CSV se encuentran organizados en ${REPO_ROOT}/Benchmarks_c/"
echo "=============================================================================="
