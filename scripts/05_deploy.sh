#!/bin/bash
mkdir -p /home/ubuntu/logs /home/ubuntu/backups
# Script: 05_deploy.sh
# Objetivo: Deploy do Dashboard de Monitoramento IoT
# Autor: Felipe Ern

mkdir -p /home/ubuntu/logs
SOURCE_DIR="/var/www/html_source" # Usaremos uma pasta diferente para evitar conflito com o volume do apache
if [ ! -d "$SOURCE_DIR" ]; then SOURCE_DIR="/home/ubuntu/source"; fi
WEB_DIR="/var/www/html"
LOG="/home/ubuntu/logs/deploy.log"

executar_deploy_iot() {
    echo "Iniciando deploy do Dashboard IoT..." | tee -a "$LOG"
    
    # Limpar diretório de destino
    rm -rf ${WEB_DIR:?}/*
    
    # Copiar novos arquivos
    cp -r "$SOURCE_DIR"/* "$WEB_DIR/"
    
    if [ -f "$WEB_DIR/index.html" ]; then
        echo "[SUCESSO] Dashboard IoT publicado em $WEB_DIR" | tee -a "$LOG"
        echo "Arquivos publicados:" | tee -a "$LOG"
        ls -R "$WEB_DIR" >> "$LOG"
    else
        echo "[ERRO] Falha no deploy. index.html não encontrado." | tee -a "$LOG"
    fi
}

executar_deploy_iot
