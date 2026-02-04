#!/bin/bash
set -e

APP_DIR="/app"
ENV_FILE="$APP_DIR/config/.env"


echo ""
echo "--------------CRIANDO VIRTUALENV--------------"

if [ ! -d "$APP_DIR/.venv" ]; then
  python3 -m venv "$APP_DIR/.venv"
fi

source "$APP_DIR/.venv/bin/activate"

echo "Python: $(which python)"
echo "Pip: $(which pip)"

echo ""

echo "--------------CARREGANDO VARIÁVEIS DE AMBIENTE--------------"

if [ -f "$ENV_FILE" ]; then
  set -a
  source "$ENV_FILE"
  set +a
  echo "Variáveis carregadas de $ENV_FILE"
else
  echo "Arquivo .env não encontrado em $ENV_FILE"
  exit 1
fi

# Garante AIRFLOW_HOME
AIRFLOW_HOME="${AIRFLOW_HOME:-/app/airflow}"

echo "AIRFLOW_HOME=$AIRFLOW_HOME"
echo "--------------INSTALANDO AIRFLOW--------------"

AIRFLOW_VERSION="2.9.1"
PYTHON_VERSION="3.12"
CONSTRAINT_URL="https://raw.githubusercontent.com/apache/airflow/constraints-${AIRFLOW_VERSION}/constraints-${PYTHON_VERSION}.txt"

if ! pip show apache-airflow &>/dev/null; then
  pip install "apache-airflow==${AIRFLOW_VERSION}" --constraint "${CONSTRAINT_URL}"
else
  echo "Airflow já instalado"
fi

echo ""
echo "--------------CRIANDO DIRETÓRIOS--------------"

mkdir -p "$AIRFLOW_HOME/dags" "$AIRFLOW_HOME/logs" "$AIRFLOW_HOME/plugins"

echo ""
echo "--------------CONFIGURAÇÃO FINAL--------------"
echo "Executor: $AIRFLOW__CORE__EXECUTOR"
echo "DB: $AIRFLOW__DATABASE__SQL_ALCHEMY_CONN"
echo "Webserver Host: $AIRFLOW__WEBSERVER__HOST"

echo ""
echo "--------------INICIALIZANDO BANCO--------------"

source ".venv/bin/activate"

pip install psycopg2-binary

airflow db init

echo ""
echo "--------------CRIANDO USUÁRIO ADMIN--------------"

airflow users create \
  --username admin \
  --password admin \
  --firstname Admin \
  --lastname User \
  --role Admin \
  --email admin@admin.com || true

echo ""
echo "✔ Airflow configurado corretamente!"
echo ""
echo "Para iniciar:"
echo "  airflow scheduler"
echo "  airflow webserver"
