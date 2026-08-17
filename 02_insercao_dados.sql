-- ==============================================================================
-- Fase 2: Povoamento do Banco de Dados com meu Backlog Real (DML)
-- ==============================================================================

USE meu_backlog_db;

-- 1. Inserindo as plataformas que eu jogo
INSERT INTO plataformas (nome_plataforma) VALUES 
('Windows PC'),
('PlayStation 4'),
('PlayStation');

-- 2. Inserindo alguns gêneros para classificar
INSERT INTO generos (nome_genero) VALUES 
('RPG'),
('Ação'),
('Sobrevivência'),
('Estratégia'),
('Aventura'),
('Deckbuilder');

-- 3. Cadastrando os Jogos no catálogo
INSERT INTO jogos (titulo) VALUES 
('Frostpunk 2'),
('Fable Anniversary'),
('007 First Light'),
('Inazuma Eleven: Victory Road'),
('The Life and Suffering of Sir Brante'),
('Final Fantasy VII'),
('Yakuza: Like a Dragon'),
('Shadow Generations'),
('Sonic Generations'),
('Vampire: The Masquerade - Bloodlines'),
('Castlevania: Lords of Shadow'),
('Resident Evil 6'),
('Zet Zillions'),
('Resident Evil 4'),
('Gujian 3'),
('Dragon Age: Inquisition - Game of the Year Edition'),
('Fallout: New Vegas');

-- 4. Associando gêneros a alguns jogos (Exemplo)
-- Frostpunk 2 (Estratégia, Sobrevivência)
INSERT INTO jogo_genero (fk_jogo, fk_genero) VALUES (1, 4), (1, 3);
-- Fallout: New Vegas (RPG, Ação)
INSERT INTO jogo_genero (fk_jogo, fk_genero) VALUES (17, 1), (17, 2);
-- Final Fantasy VII (RPG)
INSERT INTO jogo_genero (fk_jogo, fk_genero) VALUES (6, 1);

-- 5. Os registros de jogos finalizados
-- FK Plataformas: 1=PC, 2=PS4, 3=PS
INSERT INTO diario_zerados (fk_jogo, fk_plataforma, data_finalizacao, nota, favorito, platinado) VALUES 
(1, 1, '2026-08-10', 3.0, 0, 0), -- Frostpunk 2 (Assumindo data recente no mês 08)
(2, 1, '2026-08-02', 4.0, 0, 0), -- Fable Anniversary
(3, 1, '2026-07-29', 4.5, 0, 0), -- 007 First Light
(4, 1, '2026-07-25', 4.5, 0, 0), -- Inazuma Eleven
(5, 1, '2026-07-24', 3.0, 0, 0), -- The Life and Suffering of Sir Brante
(6, 3, '2026-07-16', 4.5, 0, 0), -- Final Fantasy VII (PlayStation)
(7, 1, '2026-06-14', 4.5, 0, 0), -- Yakuza: Like a Dragon
(8, 1, '2026-05-18', 4.0, 0, 0), -- Shadow Generations
(9, 1, '2026-05-16', 3.0, 0, 0), -- Sonic Generations
(10, 1, '2026-04-27', 4.5, 1, 0),-- Vampire: The Masquerade (Favorito!)
(11, 1, '2026-04-12', 4.0, 1, 0),-- Castlevania: Lords of Shadow (Favorito!)
(12, 1, '2026-04-04', 3.0, 0, 0),-- Resident Evil 6
(13, 1, '2026-04-02', 5.0, 1, 1),-- Zet Zillions (Favorito e Platinado!)
(14, 1, '2026-03-25', 5.0, 1, 0),-- Resident Evil 4 (Favorito!)
(15, 1, '2026-03-11', 4.5, 0, 0),-- Gujian 3
(16, 2, '2026-01-24', 4.5, 0, 0),-- Dragon Age: Inquisition (PS4)
(17, NULL, '2026-01-18', 4.0, 0, 0); -- Fallout: New Vegas (Sem plataforma no print)