# 🎮 Backlog — Banco de Dados MySQL

Este é um projeto prático focado na aplicação de conceitos de **bancos de dados relacionais** e na consolidação de conhecimentos em **MySQL**. Utilizando meu interesse pessoal por jogos digitais, desenvolvi uma estrutura de dados dedicada ao gerenciamento e à análise do meu catálogo de jogos finalizados durante o ano de **2026**.

## 🎯 Objetivo do Projeto

O principal objetivo deste repositório é demonstrar o domínio da **SQL (Structured Query Language)**, desenvolvendo manualmente toda a infraestrutura do banco de dados, sem a utilização de ferramentas de geração automática de código.

O projeto abrange os seguintes conceitos:

### DDL — Data Definition Language

Estruturação completa do banco de dados, incluindo:

- Criação das tabelas com `CREATE TABLE`;
- Definição de chaves primárias;
- Modelagem dos relacionamentos entre as entidades;
- Adição de restrições de chaves estrangeiras utilizando `ALTER TABLE`.

### DML — Data Manipulation Language

Povoamento do banco utilizando `INSERT INTO`, com dados baseados no meu histórico real de jogos finalizados em 2026 e atenção à preservação da **integridade referencial** entre as entidades.

### DQL — Data Query Language

Desenvolvimento de consultas SQL para extração e análise dos dados, utilizando:

- `SELECT`;
- `INNER JOIN`;
- `LEFT JOIN`;
- Junções envolvendo até quatro tabelas simultaneamente;
- Funções de agregação, como `COUNT`;
- `GROUP BY`;
- Filtros utilizando lógica booleana;
- Consultas para jogos **Favoritados** e **Platinados**;
- Consultas baseadas em avaliações, como jogos com nota superior a `4.5`.

## 🗄️ Arquitetura e Modelagem de Dados

A modelagem lógica foi projetada buscando flexibilidade na catalogação dos jogos e precisão no registro do diário de conclusões.

A arquitetura do banco é composta pelas seguintes tabelas:

### `plataformas`

Entidade responsável pelo armazenamento das plataformas de hardware utilizadas.

**Exemplos:** PC, PS4, PS5.

### `generos`

Entidade responsável pelo armazenamento das categorias temáticas dos jogos.

**Exemplos:** RPG, Ação, Aventura.

### `jogos`

Tabela principal do catálogo, responsável por armazenar os títulos dos jogos.

### `jogo_genero`

Entidade associativa responsável por representar o relacionamento **Muitos-para-Muitos (N\:M)** entre jogos e gêneros.

Isso permite que um único jogo seja classificado em múltiplos gêneros. Por exemplo, um jogo pode pertencer simultaneamente às categorias **Ação** e **RPG**.

### `diario_zerados`

É a entidade central e transacional do sistema. Ela registra cada jogo finalizado e relaciona:

- O jogo concluído;
- A plataforma utilizada;
- A data de conclusão;
- A avaliação atribuída;
- O status de **Favoritado**;
- O status de **Platinado**.

A avaliação utiliza uma escala numérica de até **5.0**.

## 📁 Estrutura do Projeto
```
├── 01_criacao_banco.sql       # DDL: Criação do banco, tabelas e chaves
├── 02_insercao_dados.sql      # DML: População das tabelas com dados de teste
├── 03_consultas_avancadas.sql # DQL: Scripts de relatórios (JOINs, GROUP BY, etc.)
└── README.md                  # Documentação do projeto
``` 

## 🚀 Como Executar o Projeto Localmente

Para reproduzir este ambiente e testar o banco de dados em sua própria máquina, siga as etapas abaixo:

**Pré-requisitos:**

- Um servidor **MySQL** instalado e em execução (versão 8.0 ou superior recomendada).
- Um cliente de interface gráfica (SGBD) para facilitar a visualização, como o **MySQL Workbench** ou **DBeaver**.

**Passo a passo:**

1. **Clone o repositório:** Faça o download ou clone este repositório para o seu computador.
2. **Abra o SGBD:** Conecte-se à sua instância local do MySQL usando o Workbench, DBeaver ou outro cliente de sua preferência.
3. **Abra e execute os scripts em ordem:** Utilize a opção de abrir arquivos (`File > Open SQL Script` no Workbench ou DBeaver) para carregar os scripts e execute-os na seguinte ordem:
   - ▶️ **`01_criacao_banco.sql`**: Execute este script primeiro. Ele irá instanciar o banco de dados `meu_backlog_db` e criar toda a estrutura das tabelas.
   - ▶️ **`02_insercao_dados.sql`**: Execute este script em seguida para popular o banco de dados com os registros de domínio, jogos e o histórico de zerados.
   - ▶️ **`03_consultas_avancadas.sql`**: Por fim, abra este arquivo. Você pode executar cada bloco de consulta individualmente para visualizar os diferentes relatórios analíticos gerados pelo projeto.
