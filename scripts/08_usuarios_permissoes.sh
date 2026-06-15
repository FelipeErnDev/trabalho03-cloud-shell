#!/bin/bash
mkdir -p /home/ubuntu/logs /home/ubuntu/backups
# Script: 08_usuarios_permissoes.sh
# Objetivo: Configurar acesso seguro aos dados dos sensores IoT
# Autor: Felipe Ern

GRUPO="iot_admins"
USUARIO="sensor_operator"
DIRETORIO="/app/iot_monitor"

configurar_acessos() {
    echo "Configurando usuários e permissões para o sistema IoT..."
    
    # Criar grupo se não existir
    getent group "$GRUPO" >/dev/null || groupadd "$GRUPO"
    
    # Criar usuário se não existir
    id -u "$USUARIO" >/dev/null 2>&1 || useradd -m -g "$GRUPO" -s /bin/bash "$USUARIO"
    
    # Aplicar permissões
    if [ -d "$DIRETORIO" ]; then
        chown -R root:"$GRUPO" "$DIRETORIO"
        chmod -R 775 "$DIRETORIO"
        echo "Permissões aplicadas em $DIRETORIO para o grupo $GRUPO."
    else
        echo "[ERRO] Diretório $DIRETORIO não encontrado. Execute o script 03 primeiro."
    fi
}

configurar_acessos
