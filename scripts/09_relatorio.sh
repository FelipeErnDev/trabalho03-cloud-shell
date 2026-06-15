#!/bin/bash
mkdir -p /home/ubuntu/logs /home/ubuntu/backups
# Script: 09_relatorio.sh
# Objetivo: Gerar relatório operacional do sistema de sensores IoT
# Autor: Felipe Ern

RELATORIO="/home/ubuntu/logs/relatorio_execucao.txt"
DATA=$(date "+%Y-%m-%d %H:%M:%S")

gerar_relatorio() {
    {
        echo "===================================================="
        echo "RELATÓRIO OPERACIONAL - INFRAESTRUTURA IOT"
        echo "Data/Hora: $DATA"
        echo "Projeto: Monitoramento de Sensores IoT"
        echo "Aluno: Felipe Ern"
        echo "===================================================="
        
        echo -e "\n--- Espaço em Disco ---"
        df -h /
        
        echo -e "\n--- Status do Apache ---"
        if pgrep apache2 > /dev/null; then echo "Status: ONLINE"; else echo "Status: OFFLINE"; fi
        
        echo -e "\n--- Últimos Backups ---"
        ls -lh /home/ubuntu/backups | tail -n 5
        
        echo -e "\n--- Usuários e Permissões Principais ---"
        ls -ld /app/iot_monitor
        grep "iot_admins" /etc/group
        
        echo -e "\n--- Resumo de Logs ---"
        tail -n 10 /home/ubuntu/logs/monitoramento.log
        
        echo "===================================================="
    } > "$RELATORIO"
    
    echo "Relatório gerado em $RELATORIO"
}

gerar_relatorio
