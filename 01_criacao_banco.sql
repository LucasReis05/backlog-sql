-- ==============================================================================
-- Fase 1: Criação do Banco de Dados e Tabelas (DDL)
-- Projeto: Backlog
-- ==============================================================================

CREATE DATABASE meu_backlog_db;

use meu_backlog_db;

-- Criando tabelas independentes (Domínios)
create table plataformas(
    id_plataforma INT AUTO_INCREMENT,
    nome_plataforma VARCHAR(50) NOT NULL UNIQUE,
    PRIMARY KEY(id_plataforma)
);

create table generos(
    id_genero INT AUTO_INCREMENT,
    nome_genero VARCHAR(50) NOT NULL UNIQUE,
    PRIMARY KEY(id_genero)
);

-- Criando a tabela de Jogos (Catálogo)
create table jogos(
    id_jogo INT AUTO_INCREMENT,
    titulo VARCHAR(150) NOT NULL,
    ano_lancamento YEAR,
    PRIMARY KEY(id_jogo)
);

-- Tabela associativa N:M (Um jogo pode ter vários gêneros)
create table jogo_genero(
    fk_jogo INT,
    fk_genero INT,
    PRIMARY KEY(fk_jogo, fk_genero),
    FOREIGN KEY (fk_jogo) references jogos(id_jogo),
    FOREIGN KEY (fk_genero) references generos(id_genero)
);

-- Criando a tabela principal do diário (Onde os registros de 'Finished' acontecem)
create table diario_zerados(
    id_registro INT AUTO_INCREMENT,
    data_finalizacao DATE NOT NULL,
    nota DECIMAL(2,1), -- Para permitir notas como 4.5 ou 5.0
    favorito BOOLEAN DEFAULT FALSE, -- O coração azul (0 = não, 1 = sim)
    platinado BOOLEAN DEFAULT FALSE, -- O troféu (0 = não, 1 = sim)
    PRIMARY KEY(id_registro)
);

-- Adicionando os relacionamentos do diário (Seu estilo de ALTER TABLE)
ALTER TABLE diario_zerados ADD COLUMN fk_jogo INT NOT NULL;
alter table diario_zerados
ADD FOREIGN KEY (fk_jogo) REFERENCES jogos(id_jogo);

ALTER TABLE diario_zerados ADD COLUMN fk_plataforma INT;
alter table diario_zerados
ADD FOREIGN KEY (fk_plataforma) REFERENCES plataformas(id_plataforma);
