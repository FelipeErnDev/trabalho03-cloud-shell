#!/bin/bash
mkdir -p /home/ubuntu/logs /home/ubuntu/backups
# Script: 07_monitoramento.sh
# Objetivo: Monitorar saúde da infraestrutura IoT
# Autor: Felipe Ern

LOG="/home/ubuntu/logs/monitoramento.log"
DATA=$(date "+%Y-%m-%d %H:%M:%S")

monitorar_sistema() {
    echo "--- Relatório de Monitoramento IoT ($DATA) ---" | tee -a "$LOG"
    
    # CPU
    CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
    echo "Uso de CPU: $CPU_USAGE%" | tee -a "$LOG"
    
    # Memória
    MEM_USAGE=$(free | grep Mem | awk '{print $3/$2 * 100.0}')
    echo "Uso de Memória: $MEM_USAGE%" | tee -a "$LOG"
    
    # Disco
    DISK_USAGE=$(df -h / | tail -1 | awk '{print $5}' | sed 's/%//')
    echo "Uso de Disco: $DISK_USAGE%" | tee -a "$LOG"
    
    # Apache
    if pgrep apache2 > /dev/null; then
        echo "[OK] Apache Dashboard em execução" | tee -a "$LOG"
    else
        echo "[ALERTA] Apache Dashboard FORA DO AR!" | tee -a "$LOG"
    fi
    
    # Alertas
    if (( $(echo "$CPU_USAGE > 80" | bc -l) )); then echo "[ALERTA] CPU Alta!" | tee -a "$LOG"; fi
    if (( $(echo "$MEM_USAGE > 80" | bc -l) )); then echo "[ALERTA] Memória Alta!" | tee -a "$LOG"; fi
    if [ "$DISK_USAGE" -gt 90 ]; then echo "[ALERTA] Disco Quase Cheio!" | tee -a "$LOG"; fi
}

monitorar_sistema
