#!/bin/bash
mkdir -p /home/ubuntu/logs /home/ubuntu/backups
# Script: 01_update.sh
# Objetivo: Atualizar o sistema de monitoramento de sensores IoT
# Autor: Felipe Ern

LOG_FILE="/home/ubuntu/logs/update.log"

atualizar_sistema() {
    echo "--- Iniciando Atualização do Sistema IoT ---" | tee -a "$LOG_FILE"
    date >> "$LOG_FILE"
    
    if apt update && apt upgrade -y; then
        echo "[SUCESSO] Sistema atualizado com sucesso." | tee -a "$LOG_FILE"
    else
        echo "[ERRO] Falha ao atualizar o sistema." | tee -a "$LOG_FILE"
        return 1
    fi
}

# Execução da função
atualizar_sistema
