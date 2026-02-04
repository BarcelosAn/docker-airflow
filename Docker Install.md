# Docker

### Semelhança entre o docker e um ambiente virtual python
- Um **ambiente virtual do Python** (tipo o `venv`) serve para isolar **bibliotecas**: você cria um espacinho onde seu projeto tem só as versões de pacotes que ele precisa, sem bagunçar o resto do computador.
  
- O **Docker** vai além: ele isola **tudo**.  
  Não só bibliotecas de Python, mas também:
  - o próprio Python (se precisar de uma versão específica),
  - programas que o Python usa,
  - banco de dados (como MySQL, MongoDB),
  - configurações do sistema (tipo variáveis de ambiente, permissões),
  - e até o sistema operacional que o programa precisa (tipo um mini Linux só para ele).

Então é tipo um **ambiente virtual gigante** que engloba o programa inteirinho!
**Dockerfile** é um arquivo de texto onde você escreve as instruções para criar uma imagem Docker.  
 
Nele, você fala o que a imagem precisa ter: qual sistema usar, quais programas instalar, quais pastas criar, e o que rodar quando o container começar.  
 
Resumindo: **é o "passo a passo" que o Docker usa para montar seu ambiente**.


## Sintaxe Básica no Dockerfile
Aqui estão as principais instruções que você encontra em um Dockerfile:

**`FROM`**  
Define a imagem base para o container.
```dockerfile
FROM python:3.12-slim
```
> Começar com uma imagem que já tenha Python instalado.


**`RUN`**  
Executa comandos no momento da criação da imagem.
```dockerfile
RUN pip install --upgrade pip
```
> Serve para instalar pacotes, atualizar programas etc.


**`WORKDIR`**  
Define o diretório de trabalho dentro do container.
```dockerfile
WORKDIR /app
```
> É como dar um `cd /app` no terminal.


**`CMD`**  
Comando padrão que será executado quando o container iniciar.
```dockerfile
CMD ["bash"]
```
> Pode ser usado para abrir um terminal ou rodar um app.


**`COPY`**  
Copia arquivos/diretórios do seu computador para o container.
```dockerfile
COPY . /app
```
> Copia tudo da pasta atual para dentro de `/app` no container.


**`EXPOSE`**  
Indica quais portas o container usará (informativo, não abre a porta sozinho).
```dockerfile
EXPOSE 8080
```
> Exemplo: apps web que rodam na porta 8080.


**`ENV`**  
Define variáveis de ambiente dentro do container.
```dockerfile
ENV VARIAVEL=valor
```
> Útil para configurar senhas, modos de execução, etc.



**Resumo:**
- `FROM`: imagem base.
- `RUN`: comando durante a criação da imagem.
- `WORKDIR`: diretório de trabalho.
- `CMD`: comando inicial ao rodar container.
- `COPY`: copiar arquivos para dentro do container.
- `EXPOSE`: expor porta do container.
- `ENV`: criar variáveis de ambiente.

## Execução
### Criar um Dockerfile
Crie um Dockerfile com alguns parâmetros de criação da imagem. Por exemplo:

```docker
# Usar imagem oficial do Python 3.12
FROM python:3.12-slim

# Atualizar o pip
RUN pip install --upgrade pip

# Instalar o Apache Airflow (última versão compatível)
RUN pip install "apache-airflow==2.9.1" --constraint "https://raw.githubusercontent.com/apache/airflow/constraints-2.9.1/constraints-3.12.txt"

# Definir variáveis de ambiente para o Airflow
ENV AIRFLOW_HOME=/app/airflow
ENV AIRFLOW__SCHEDULER__DAG_DIR_LIST_INTERVAL=10
ENV AIRFLOW__CORE__LOAD_EXAMPLES=False

# Criar diretórios necessários
RUN mkdir -p /app/airflow/data /app/airflow/dags

# Criar uma pasta para trabalhar
WORKDIR /app

# Definir o comando inicial (quando você rodar o container)
CMD ["bash"]

```


## Instalação
1. **Instalar o Docker Desktop**
    a. Deixe a opção WSL 2 marcada (isso permitirá que você tenha um ambiente Linux).
2. **Ativar ou desativar recursos do Windows**
    a. Ative as opções *Plataforma de Máquina Virtual* e *Subsistema do Windows para Linux*.
3. **Ativar Virtualização na BIOS**
    a. Procure por uma opção como *Intel Virtualization Technology (VT-x)* ou *AMD-V*.
    b. Caso haja algum problema, procure na internet pelo modelo da sua BIOS e a localização da opção.


### Criar a imagem com base no Dockerfile
```bash
docker build -t nome-da-imagem .
```

---

### Executar a imagem e criar um container permanente
```bash
docker run -it --name meu_container -p 8080:8080 nome-da-imagem
```
Quando iniciar a imagem, ela já entrará diretamente no diretório do `WORKDIR`.

---

### Executar a imagem e criar um container permanente com um diretório local
```bash
docker run -it --name meu_container -p 8080:8080 -v /caminho/local:/app nome-da-imagem
```
* `-it`: Executa o container de forma interativa, permitindo acesso ao terminal (útil para depuração ou interação direta).
* `-p`: 8080:8080: Mapeia a porta 8080 do container para a porta 8080 do seu sistema, permitindo o acesso ao Airflow via URL http://localhost:8080.
* `-v`: /caminho/local:/app: Cria um volume entre o diretório `/caminho/local` no seu sistema e o diretório `/app` dentro do container. Isso é importante para manter os arquivos persistentes. Qualquer arquivo colocado no diretório local será refletido no container em `/app`, e quando o container for parado, o conteúdo será preservado.
* `nome-da-imagem`: O nome da imagem Docker que você criou anteriormente.

---

### Executar a imagem e criar um container temporário
```bash
docker run -it --rm -p 8080:8080 nome-da-imagem
```
Ao usar a flag `--rm`, o container será removido assim que parar, apagando todos os arquivos criados dentro dele. Para evitar isso, não use `--rm` e utilize volumes para garantir que seus arquivos (como o `main.py`) sejam preservados fora do container.

## Administração
### Ver todas as imagens e sua disponibilidade
```bash
docker images
```

---

### Ver todos os containers e sua disponibilidade
```bash
docker ps
```

---

### Criar uma nova imagem a partir do container atual
```bash
docker commit container_id nome-nova-imagem:<tag>
```
* `<tag>`: (Opcional) A tag da imagem, como `latest` ou um número de versão, por exemplo `v1`.
* Ao usar `docker commit` para criar uma nova imagem a partir de um container, o Docker **não cria uma duplicata completa da imagem anterior**. Em vez disso, ele cria uma nova camada com as modificações, e o tamanho da nova imagem será a soma da imagem original mais as modificações. Isso ajuda a economizar espaço, pois a duplicação completa não ocorre.

**Exemplo com camadas:**
   * `imagem_a:v1`: 400MB.
   * `imagem_a:v2`: (após modificações) Se as modificações feitas no container adicionaram **50MB** de novas alterações, a nova imagem `imagem_a:v2` terá **450MB** (400MB da base + 50MB das modificações).

* Não é possível substituir uma imagem utilizando `commit`. Para isso, crie uma nova imagem com uma tag diferente.
