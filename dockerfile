# Usar imagem oficial do Python 3.12
FROM python:3.12-slim

# Atualizar o pip
RUN pip install --upgrade pip

# Criar uma pasta para trabalhar
WORKDIR /app
RUN mkdir -p /app/config
COPY config /app/config

# Definir o comando inicial (quando você rodar o container)
CMD ["bash"]
