#!/bin/bash
mkdir -p /home/ubuntu/logs /home/ubuntu/backups
# Script: 03_estrutura.sh
# Objetivo: Criar estrutura de diretórios temática para Sensores IoT
# Autor: Felipe Ern

BASE_DIR="/app/iot_monitor"

criar_estrutura_iot() {
    echo "Limpando estruturas antigas e criando novo ambiente IoT..."
    rm -rf "$BASE_DIR"
    
    mkdir -p "$BASE_DIR/sensores/temperatura"
    mkdir -p "$BASE_DIR/sensores/umidade"
    mkdir -p "$BASE_DIR/sensores/presenca"
    mkdir -p "$BASE_DIR/coletas"
    mkdir -p "$BASE_DIR/alertas"
    mkdir -p "$BASE_DIR/logs"
    mkdir -p "$BASE_DIR/backups"
    
    # Arquivos iniciais de simulação
    touch "$BASE_DIR/sensores/config.json"
    echo "{\"status\": \"operacional\"}" > "$BASE_DIR/sensores/config.json"
    
    echo "Estrutura criada em $BASE_DIR"
}

criar_estrutura_iot
