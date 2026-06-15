#!/bin/bash
mkdir -p /home/ubuntu/logs /home/ubuntu/backups
# Script: 04_backup.sh
# Objetivo: Backup dos dados de sensores e configurações IoT
# Autor: Felipe Ern

ORIGEM="/app/iot_monitor"
DESTINO="/home/ubuntu/backups"
DATA=$(date +%Y-%m-%d_%H-%M)
ARQUIVO="backup_iot_sensores_$DATA.tar.gz"
LOG="/home/ubuntu/logs/backup.log"

realizar_backup_iot() {
    echo "Iniciando backup dos dados IoT..." | tee -a "$LOG"
    
    if [ ! -d "$ORIGEM" ]; then
        echo "[ERRO] Diretório de origem $ORIGEM não existe." | tee -a "$LOG"
        return 1
    fi

    tar -czf "$DESTINO/$ARQUIVO" "$ORIGEM" 2>> "$LOG"
    
    if [ $? -eq 0 ]; then
        echo "[SUCESSO] Backup criado: $ARQUIVO" | tee -a "$LOG"
    else
        echo "[ERRO] Falha ao criar backup." | tee -a "$LOG"
    fi
}

realizar_backup_iot
