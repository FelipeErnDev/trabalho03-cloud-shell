#!/bin/bash
mkdir -p /home/ubuntu/logs /home/ubuntu/backups
# Script: menu.sh
# Objetivo: Menu interativo para administração da infraestrutura IoT
# Autor: Felipe Ern
# Instituição: Unidavi

# Garantir que todos os scripts tenham permissão de execução
chmod +x /home/ubuntu/scripts/*.sh

while true; do
    clear
    echo "===================================================="
    echo "       SISTEMA DE MONITORAMENTO DE SENSORES IOT      "
    echo "       Criado por: Felipe Ern | Instituição: Unidavi "
    echo "===================================================="
    echo "1 - Atualizar sistema"
    echo "2 - Instalar/Validar Apache (Dashboard)"
    echo "3 - Criar estrutura do projeto IoT"
    echo "4 - Realizar backup dos dados"
    echo "5 - Fazer deploy do Dashboard"
    echo "6 - Gerenciar processos"
    echo "7 - Monitorar saúde do sistema"
    echo "8 - Configurar usuários e permissões"
    echo "9 - Gerar relatório operacional"
    echo "0 - Sair"
    echo "===================================================="
    read -p "Escolha uma opção: " OPCAO

    case $OPCAO in
        1) /home/ubuntu/scripts/01_update.sh ;;
        2) /home/ubuntu/scripts/02_apache.sh ;;
        3) /home/ubuntu/scripts/03_estrutura.sh ;;
        4) /home/ubuntu/scripts/04_backup.sh ;;
        5) /home/ubuntu/scripts/05_deploy.sh ;;
        6) 
            read -p "Ação (listar/buscar/matar): " AC
            if [ "$AC" == "listar" ]; then
                /home/ubuntu/scripts/06_processos.sh listar
            else
                read -p "Parâmetro (nome ou PID): " PAR
                /home/ubuntu/scripts/06_processos.sh "$AC" "$PAR"
            fi
            ;;
        7) /home/ubuntu/scripts/07_monitoramento.sh ;;
        8) /home/ubuntu/scripts/08_usuarios_permissoes.sh ;;
        9) /home/ubuntu/scripts/09_relatorio.sh ;;
        0) echo "Saindo..."; exit 0 ;;
        *) echo "Opção inválida!" ;;
    esac
    read -p "Pressione Enter para continuar..."
done
