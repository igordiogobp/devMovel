# Descritivo do Sistema

Este documento descreve a arquitetura, tecnologias e os procedimentos para executar o sistema de gerenciamento de usuários.

## Visão Geral

O sistema é composto por duas partes principais:

1.  **Front-end**: Uma aplicação web desenvolvida com Flutter para a interface do usuário.
2.  **Back-end**: Uma API RESTful desenvolvida com Node.js e Express para gerenciar os dados dos usuários.

---

## Tecnologias Utilizadas

### Front-end (Aplicação Cliente)

*   **Framework**: [Flutter](https://flutter.dev/) - Um kit de ferramentas de UI do Google para criar aplicativos bonitos e compilados nativamente para mobile, web e desktop a partir de uma única base de código.
*   **Linguagem**: [Dart](https://dart.dev/)

### Back-end (API)

*   **Ambiente de Execução**: [Node.js](https://nodejs.org/) - Um ambiente de execução JavaScript server-side.
*   **Framework**: [Express.js](https://expressjs.com/pt-br/) - Um framework para Node.js que simplifica a criação de APIs RESTful.
*   **Banco de Dados**: [PostgreSQL](https://www.postgresql.org/) - Um poderoso sistema de banco de dados relacional de código aberto. A comunicação é feita através da biblioteca `pg`.
*   **Documentação da API**: [Swagger](https://swagger.io/) - Utilizado para projetar, construir, documentar e consumir serviços RESTful. A interface da documentação é servida com `swagger-ui-express` e as definições são geradas com `swagger-jsdoc`.
*   **CORS**: O pacote `cors` é utilizado para permitir que a aplicação front-end acesse os recursos da API.

---

## Como Executar o Projeto

Siga os passos abaixo para configurar e executar o ambiente de desenvolvimento completo.

### Pré-requisitos

*   [Node.js](https://nodejs.org/en/download/) (versão 14 ou superior)
*   [Flutter SDK](https://docs.flutter.dev/get-started/install)
*   Um servidor de banco de dados PostgreSQL em execução.

### 1. Configurando e Rodando o Back-end

1.  **Navegue até a raiz do projeto**:
    ```bash
    cd /caminho/para/devMOVEL
    ```

2.  **Instale as dependências do Node.js**:
    ```bash
    npm install
    ```

3.  **Configure a Conexão com o Banco de Dados**:
    Certifique-se de que o arquivo `src/config/db.js` contém as credenciais corretas para a conexão com o seu banco de dados PostgreSQL.

4.  **Inicie o servidor da API**:
    ```bash
    node server.js
    ```
    Por padrão, o servidor será iniciado na porta definida no `server.js` (geralmente `3000` ou `5000`). A documentação da API estará disponível em `/api-docs`.

### 2. Configurando e Rodando o Front-end

1.  **Navegue até o diretório do front-end**:
    ```bash
    cd front_usuarios
    ```

2.  **Instale as dependências do Flutter**:
    ```bash
    flutter pub get
    ```

3.  **Execute a aplicação web**:
    Para rodar no Chrome:
    ```bash
    flutter run -d chrome
    ```
    Para rodar em um servidor web local e abrir em qualquer navegador (como o Firefox):
    ```bash
    flutter run -d web-server
    ```
    Após executar o comando acima, o terminal irá fornecer uma URL (ex: `http://localhost:12345`). Copie e cole essa URL no seu navegador de preferência.

---
