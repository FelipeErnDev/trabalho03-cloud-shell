# Trabalho 03 - Linux, Shell Script e Cloud Computing

## Aluno

Felipe Ern

## Tema

Infraestrutura para um Sistema de Monitoramento de Sensores IoT

## Descrição do Projeto

Este projeto simula a infraestrutura de um sistema de monitoramento de sensores IoT em um ambiente de Cloud Computing, utilizando Docker para containerização e Shell Script para automação operacional. O objetivo é demonstrar a capacidade de gerenciar, monitorar e automatizar tarefas essenciais para a manutenção de um ambiente de IoT, como atualização de sistema, instalação de serviços (Apache para dashboard), backup de dados, deploy de aplicações web estáticas, monitoramento de recursos e gerenciamento de usuários e permissões. O ambiente é projetado para ser robusto e facilmente reproduzível, com foco na adaptabilidade ao tema de IoT.

## Tecnologias Utilizadas

* **Linux Ubuntu:** Sistema operacional base para o container.
* **Docker:** Ferramenta para containerização do ambiente, garantindo isolamento e portabilidade.
* **Docker Compose:** Orquestração de múltiplos serviços Docker (neste caso, um único serviço com volume persistente).
* **Apache:** Servidor web utilizado para hospedar o dashboard de monitoramento IoT.
* **Shell Script:** Linguagem de script para automação de todas as tarefas operacionais e administrativas.
* **GitHub:** (Assumido para versionamento do código).
* **DockerHub:** (Assumido para publicação da imagem Docker).

## Estrutura do Projeto

O repositório `trabalho03-cloud-shell/` contém a seguinte estrutura:

```
trabalho03-cloud-shell/
├── Dockerfile
├── docker-compose.yml
├── README.md
├── scripts/
│   ├── 01\_update.sh
│   ├── 02\_apache.sh
│   ├── 03\_estrutura.sh
│   ├── 04\_backup.sh
│   ├── 05\_deploy.sh
│   ├── 06\_processos.sh
│   ├── 07\_monitoramento.sh
│   ├── 08\_usuarios\_permissoes.sh
│   ├── 09\_relatorio.sh
│   └── menu.sh
├── source/
│   ├── index.html
│   ├── sobre.html
│   └── assets/ (vazio, para expansão futura)
├── backups/ (diretório para backups gerados)
├── logs/ (diretório para logs gerados)
└── evidencias/ (diretório para evidências, a serem preenchidas pelo aluno)
```

* **Dockerfile:** Define a imagem Docker do ambiente, incluindo a instalação de dependências e cópia dos scripts e arquivos do site.
* **docker-compose.yml:** Orquestra a criação e execução do container Docker, configurando volumes persistentes para dados, logs e backups.
* **scripts/:** Contém todos os scripts Shell para automação das tarefas.
* **source/:** Contém os arquivos HTML e assets do dashboard web estático.
* **backups/, logs/, evidencias/:** Diretórios para armazenamento de backups, logs e evidências, respectivamente.

## Como Executar o Projeto

1. **Clone o repositório:**

&#x20;   ```bash
    git clone <link-do-seu-repositorio>
    cd trabalho03-cloud-shell
    ```

2. **Construa e inicie o container Docker:**

&#x20;   ```bash
    docker compose up -d --build
    ```

3. **Acesse o terminal do container:**

&#x20;   ```bash
    docker exec -it iot-monitor-container bash
    ```

   Dentro do container, você estará no diretório `/home/ubuntu/`. Os scripts estarão em `/home/ubuntu/scripts/`.

   ## Como Acessar o Apache no Navegador

   Após iniciar o container com `docker compose up -d --build`, o servidor Apache estará acessível na porta 80 do seu host. Abra seu navegador e acesse:

   ```
http://localhost/
```

   Você verá o dashboard de monitoramento IoT.

   ## Scripts Disponíveis

   Todos os scripts estão localizados no diretório `scripts/` dentro do container (`/home/ubuntu/scripts/`). Para executá-los, certifique-se de estar no diretório correto ou use o caminho completo.

|Script|Descrição|
|-|-|
|`01\_update.sh`|Atualiza os pacotes do sistema Ubuntu dentro do container.|
|`02\_apache.sh`|Instala o servidor web Apache2 e verifica seu status e versão.|
|`03\_estrutura.sh`|Cria a estrutura de diretórios temática para o sistema IoT (`/app/iot\_monitor`).|
|`04\_backup.sh`|Realiza um backup compactado (`.tar.gz`) dos dados do sistema IoT para o diretório `backups/`.|
|`05\_deploy.sh`|Copia os arquivos do dashboard web estático (`source/`) para o diretório de publicação do Apache (`/var/www/html`).|
|`06\_processos.sh`|Gerencia processos do sistema: lista, busca por nome e encerra por PID. Ex: `./06\_processos.sh listar`, `./06\_processos.sh buscar apache`, `./06\_processos.sh matar <PID>`.|
|`07\_monitoramento.sh`|Monitora o uso de CPU, memória RAM, disco e o status do Apache, emitindo alertas se os limites forem excedidos.|
|`08\_usuarios\_permissoes.sh`|Cria um grupo (`iot\_admins`) e um usuário (`sensor\_operator`), aplicando permissões adequadas aos diretórios do projeto IoT.|
|`09\_relatorio.sh`|Gera um relatório operacional detalhado com informações do sistema, status do Apache, backups, usuários e logs.|
|`menu.sh`|Script principal que oferece um menu interativo para executar todas as tarefas automatizadas.|

## Como Executar Cada Script (Exemplos dentro do container)

```bash
# Para executar o script de atualização
/home/ubuntu/scripts/01\_update.sh

# Para executar o script de instalação do Apache
/home/ubuntu/scripts/02\_apache.sh

# Para executar o script de criação de estrutura
/home/ubuntu/scripts/03\_estrutura.sh

# Para executar o script de backup
/home/ubuntu/scripts/04\_backup.sh

# Para executar o script de deploy
/home/ubuntu/scripts/05\_deploy.sh

# Para listar processos
/home/ubuntu/scripts/06\_processos.sh listar

# Para buscar processo 'apache'
/home/ubuntu/scripts/06\_processos.sh buscar apache

# Para matar um processo (substitua <PID> pelo ID do processo)
/home/ubuntu/scripts/06\_processos.sh matar <PID>

# Para executar o script de monitoramento
/home/ubuntu/scripts/07\_monitoramento.sh

# Para executar o script de usuários e permissões
/home/ubuntu/scripts/08\_usuarios\_permissoes.sh

# Para executar o script de relatório
/home/ubuntu/scripts/09\_relatorio.sh
```

## Como Executar o Menu Principal

Dentro do terminal do container, execute:

```bash
/home/ubuntu/scripts/menu.sh
```

Isso iniciará o menu interativo, permitindo que você execute as tarefas de forma facilitada.

## Evidências

(Esta seção deve ser preenchida pelo aluno com prints e arquivos na pasta `evidencias/` demonstrando o funcionamento de cada requisito, conforme especificado no enunciado do trabalho.)

## DockerHub

(Link para a imagem Docker publicada no DockerHub. https://hub.docker.com/repository/docker/felipeerndev/trabalho03-iot/general)

## 

