# Projeto Airflow com Docker e Postgres

Este projeto configura o **Apache Airflow 2.9.1** utilizando **Docker**, **Python 3.12**, e **PostgreSQL** como banco de dados. Ele permite rodar o Airflow em um ambiente isolado, com virtualenv, e executar DAGs localmente usando o **LocalExecutor**.

---

## Estrutura do Projeto

```
├── dockerfile
├── docker-compose.yml
├── config
│   ├── .env
│   └── config.sh
└── README.md
```

* **Dockerfile**: Cria a imagem base do Airflow usando Python 3.12 e copia as configurações.
* **docker-compose.yml**: Configura o serviço do PostgreSQL.
* **config/.env**: Variáveis de ambiente do Airflow e do banco de dados.
* **config/config.sh**: Script para criar virtualenv, instalar dependências, inicializar o banco e criar usuário admin.

---

## Pré-requisitos

* Docker e Docker Compose instalados
* Acesso à internet para baixar imagens e pacotes Python

---

## Passo 1: Iniciar o PostgreSQL

No diretório do projeto, rode:

```bash
docker-compose up -d
```

Isso irá iniciar o container do PostgreSQL com as seguintes configurações:

* **Usuário**: `admin`
* **Senha**: `admin123`
* **Banco de dados**: `DB_AIRFLOW`
* Porta **5432** mapeada para localhost

---

## Passo 2: Criar imagem e container do Airflow

1. Build da imagem:

```bash
docker build -t airflow .
```

2. Criar e iniciar o container:

```bash
docker run -it --name airflow-container -p 8080:8080 airflow
```

> O container ficará em modo interativo (`-it`) e a porta 8080 será usada pelo webserver do Airflow.

---

## Passo 3: Configurar e inicializar o Airflow

Dentro do container do Airflow, rode o script **config.sh** usando `source`:

```bash
source config/config.sh
```

⚠️ **Importante**: O script deve ser executado com `source` e não com `bash`, pois ele carrega as variáveis de ambiente e ativa a virtualenv corretamente.

O script realiza:

1. Criação de uma virtualenv em `/app/.venv`
2. Carregamento das variáveis do arquivo `.env`
3. Instalação do Apache Airflow 2.9.1 e dependências (incluindo `psycopg2-binary`)
4. Criação dos diretórios do Airflow (`dags`, `logs`, `plugins`)
5. Inicialização do banco do Airflow
6. Criação do usuário **admin**

---

## Passo 4: Rodar Airflow


Antes de iniciar os serviços do Airflow, **inicialize o banco de dados** com:

```bash
airflow db init
```

Depois, você pode iniciar os serviços do Airflow:

```bash
# Rodar o scheduler
airflow scheduler

# Em outro terminal (ou aba) rodar o webserver
airflow webserver --port 8080
```

O Airflow ficará disponível em: [http://localhost:8080](http://localhost:8080)

* **Usuário**: `admin`
* **Senha**: `admin`

---

## Variáveis de Ambiente (config/.env)

```env
AIRFLOW_HOME=/app/airflow
AIRFLOW__CORE__EXECUTOR=LocalExecutor
AIRFLOW__CORE__LOAD_EXAMPLES=False
AIRFLOW__SCHEDULER__DAG_DIR_LIST_INTERVAL=10
AIRFLOW__WEBSERVER__HOST=0.0.0.0
AIRFLOW__DATABASE__SQL_ALCHEMY_CONN=postgresql+psycopg2://admin:admin123@192.168.1.4:5432/DB_AIRFLOW
```

> Ajuste o IP do banco (`192.168.1.4`) conforme o endereço do seu host Docker.

---

## Estrutura do Airflow após configuração

```
/app/airflow
├── dags
├── logs
└── plugins
```

---

## Observações

* O script `config.sh` é **idempotente**: se o Airflow já estiver instalado ou se o usuário admin já existir, ele não cria duplicados.
* Sempre use `source config/config.sh` para garantir que o ambiente virtual e as variáveis sejam carregadas.
* Este setup é para desenvolvimento/local. Para produção, recomenda-se usar **Docker Compose** para todos os serviços do Airflow, incluindo Scheduler, Webserver e Worker, além de volumes persistentes.

