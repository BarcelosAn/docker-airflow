## **1. Navegação no Terminal**

| Comando                  | Descrição                                                               |
| ------------------------ | ----------------------------------------------------------------------- |
| `pwd`                    | Mostra o diretório atual                                                |
| `ls`                     | Lista arquivos e pastas                                                 |
| `ls -l`                  | Lista detalhada com permissões e tamanho                                |
| `ls -a`                  | Lista incluindo arquivos ocultos (`.arquivo`)                           |
| `cd /caminho/para/pasta` | Mudar para um diretório específico                                      |
| `cd ..`                  | Voltar um nível de diretório                                            |
| `cd ~` ou `cd`           | Ir para o diretório home                                                |
| `tree`                   | Mostra diretórios em árvore (precisa instalar: `sudo apt install tree`) |

---

## **2. Manipulação de Arquivos e Pastas**

| Comando                    | Descrição                                     |
| -------------------------- | --------------------------------------------- |
| `touch arquivo.txt`        | Cria um arquivo vazio                         |
| `mkdir pasta`              | Cria uma pasta                                |
| `rm arquivo.txt`           | Remove um arquivo                             |
| `rm -r pasta`              | Remove uma pasta e todo o conteúdo            |
| `cp arquivo.txt /destino/` | Copia um arquivo                              |
| `cp -r pasta/ /destino/`   | Copia pasta recursivamente                    |
| `mv arquivo.txt /destino/` | Move ou renomeia um arquivo                   |
| `cat arquivo.txt`          | Exibe o conteúdo do arquivo                   |
| `less arquivo.txt`         | Visualiza arquivo paginando                   |
| `head arquivo.txt`         | Mostra as primeiras linhas                    |
| `tail arquivo.txt`         | Mostra as últimas linhas                      |
| `tail -f arquivo.log`      | Mostra em tempo real as alterações do arquivo |

---

## **3. Gerenciamento de Processos**

| Comando       | Descrição                                                          |
| ------------- | ------------------------------------------------------------------ |
| `ps`          | Lista processos em execução                                        |
| `ps aux`      | Lista detalhada de todos os processos                              |
| `top`         | Monitor de processos em tempo real                                 |
| `htop`        | Versão avançada do top (precisa instalar: `sudo apt install htop`) |
| `kill PID`    | Mata um processo pelo PID                                          |
| `kill -9 PID` | Força a finalização de um processo                                 |
| `jobs`        | Lista jobs em background no terminal                               |
| `fg %1`       | Traz um job para o foreground                                      |
| `bg %1`       | Coloca um job em background                                        |

---

## **4. Redirecionamento e Pipes**

| Comando                     | Descrição                                    |                                    |
| --------------------------- | -------------------------------------------- | ---------------------------------- |
| `comando > arquivo.txt`     | Redireciona saída para arquivo (sobrescreve) |                                    |
| `comando >> arquivo.txt`    | Redireciona saída para arquivo (append)      |                                    |
| `comando 2> erro.txt`       | Redireciona erros para arquivo               |                                    |
| `comando1                   | comando2`                                    | Pipe: saída do 1 para entrada do 2 |
| `grep "texto" arquivo.txt`  | Procura por texto dentro de arquivos         |                                    |
| `grep -r "texto" pasta/`    | Procura recursivamente em uma pasta          |                                    |
| `wc -l arquivo.txt`         | Conta linhas do arquivo                      |                                    |
| `cut -d',' -f1 arquivo.csv` | Extrai colunas de arquivos delimitados       |                                    |

---

## **5. Permissões e Usuários**

| Comando                       | Descrição                          |
| ----------------------------- | ---------------------------------- |
| `chmod 755 arquivo`           | Altera permissões de arquivo/pasta |
| `chmod +x script.sh`          | Dá permissão de execução           |
| `chown usuario:grupo arquivo` | Muda proprietário e grupo          |
| `whoami`                      | Mostra usuário atual               |
| `sudo comando`                | Executa comando como root          |
| `su - usuario`                | Troca de usuário                   |

---

## **6. Rede e Conectividade**

| Comando                        | Descrição                        |
| ------------------------------ | -------------------------------- |
| `ping google.com`              | Testa conexão com host           |
| `ifconfig` ou `ip a`           | Mostra interfaces de rede        |
| `curl http://site.com`         | Faz requisição HTTP              |
| `wget http://site.com/arquivo` | Baixa arquivos da internet       |
| `netstat -tulnp`               | Mostra portas abertas e serviços |
| `ss -tuln`                     | Alternativa moderna ao netstat   |

---

## **7. Pacotes e Sistema**

| Comando                   | Descrição                                 |
| ------------------------- | ----------------------------------------- |
| `sudo apt update`         | Atualiza lista de pacotes (Debian/Ubuntu) |
| `sudo apt upgrade`        | Atualiza pacotes instalados               |
| `sudo apt install pacote` | Instala um pacote                         |
| `sudo apt remove pacote`  | Remove um pacote                          |
| `df -h`                   | Mostra uso de disco                       |
| `du -sh pasta/`           | Mostra tamanho da pasta                   |
| `free -h`                 | Mostra memória disponível                 |

---

## **8. Atalhos Úteis do Terminal**

| Atalho     | Função                                         |
| ---------- | ---------------------------------------------- |
| `Ctrl + C` | Interrompe comando em execução                 |
| `Ctrl + Z` | Suspende comando e envia para background       |
| `Ctrl + D` | Encerra sessão do terminal                     |
| `Ctrl + L` | Limpa a tela (como `clear`)                    |
| `Tab`      | Autocompleta comandos e nomes de arquivos      |
| `!!`       | Repete último comando                          |
| `!comando` | Repete último comando que começa com “comando” |
| `Ctrl + R` | Busca histórico de comandos interativamente    |

