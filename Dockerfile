FROM ubuntu:latest

LABEL maintainer="Felipe Ern"

# Atualizar o sistema e instalar dependências
RUN apt update && apt upgrade -y && \
    apt install -y apache2 curl iproute2 procps net-tools tree bc && \
    rm -rf /var/lib/apt/lists/*

# Copiar scripts e dar permissão de execução
COPY scripts/ /home/ubuntu/scripts/
RUN chmod +x /home/ubuntu/scripts/*.sh

# Criar diretórios do projeto
RUN mkdir -p /app/iot_monitor/sensores/temperatura \
    /app/iot_monitor/sensores/umidade \
    /app/iot_monitor/sensores/presenca \
    /app/iot_monitor/coletas \
    /app/iot_monitor/alertas \
    /app/iot_monitor/logs \
    /app/iot_monitor/backups

# Copiar o site estático
COPY source/ /var/www/html/

# Expor porta do Apache
EXPOSE 80

# Iniciar Apache e o menu de scripts
RUN mkdir -p /home/ubuntu/logs /home/ubuntu/backups /home/ubuntu/scripts /home/ubuntu/source
CMD service apache2 start && /home/ubuntu/scripts/menu.sh
