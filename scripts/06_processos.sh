#!/bin/bash
mkdir -p /home/ubuntu/logs /home/ubuntu/backups
# Script: 06_processos.sh
# Objetivo: Gerenciar processos do sistema de monitoramento IoT
# Autor: Felipe Ern

listar_processos() {
    echo "--- Processos Ativos no Sistema IoT ---"
    ps aux | head -n 20
}

buscar_processo() {
    if [ -z "$1" ]; then
        echo "Uso: $0 buscar <nome>"
        return 1
    fi
    echo "Buscando processos relacionados a: $1"
    ps aux | grep -i "$1" | grep -v grep
}

matar_processo() {
    if [ -z "$1" ]; then
        echo "[ERRO] PID não informado. Uso: $0 matar <PID>"
        return 1
    fi
    echo "Encerrando processo PID: $1"
    kill -9 "$1" && echo "Processo encerrado." || echo "Falha ao encerrar processo."
}

case "$1" in
    listar) listar_processos ;;
    buscar) buscar_processo "$2" ;;
    matar) matar_processo "$2" ;;
    *) echo "Opções: listar | buscar <nome> | matar <PID>" ;;
esac
