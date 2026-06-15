#!/bin/bash
mkdir -p /home/ubuntu/logs /home/ubuntu/backups
# Script: 02_apache.sh
# Objetivo: Instalar e validar Apache para o Dashboard IoT
# Autor: Felipe Ern

LOG_FILE="/home/ubuntu/logs/apache.log"

instalar_apache() {
    echo "Instalando Apache2 e dependências para monitoramento..." | tee -a "$LOG_FILE"
    apt update && apt install -y apache2 curl >> "$LOG_FILE" 2>&1
}

verificar_apache() {
    if systemctl is-active --quiet apache2 || pgrep apache2 > /dev/null; then
        echo "[OK] Apache está em execução." | tee -a "$LOG_FILE"
    else
        echo "[ALERTA] Apache não está rodando. Tentando iniciar..." | tee -a "$LOG_FILE"
        service apache2 start >> "$LOG_FILE" 2>&1
    fi
}

versao_apache() {
    VERSION=$(apache2 -v | head -n 1)
    echo "Versão do Apache: $VERSION" | tee -a "$LOG_FILE"
}

# Execução
instalar_apache
verificar_apache
versao_apache
