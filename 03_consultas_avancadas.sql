-- ==============================================================================
-- Fase 3: Consultas e Relatórios (DQL) - Analisando meu Histórico
-- ==============================================================================

USE meu_backlog_db;

-- 1. Quais foram as minhas maiores notas? (Jogos nota 4.5 ou 5.0)
select j.titulo, d.nota 
from diario_zerados as d
inner join jogos as j
    on d.fk_jogo = j.id_jogo
where d.nota >= 4.5
order by d.nota desc, j.titulo asc;

-- 2. Mostrar todos os jogos que eu Favoritei
select j.titulo, d.data_finalizacao, d.nota
from diario_zerados as d
inner join jogos as j
    on d.fk_jogo = j.id_jogo
where d.favorito = TRUE;

-- 3. Relatório Completo: Título, Plataforma, Data e Nota (Ordenado dos mais recentes pro mais antigo)
select j.titulo, p.nome_plataforma, d.data_finalizacao, d.nota
from diario_zerados as d
inner join jogos as j
    on d.fk_jogo = j.id_jogo
left join plataformas as p -- Left Join aqui caso algum jogo não tenha plataforma registrada (ex: Fallout)
    on d.fk_plataforma = p.id_plataforma
order by d.data_finalizacao desc;

-- 4. Agregação: Quantos jogos eu zerei por plataforma esse ano?
select p.nome_plataforma, count(d.id_registro) as total_jogos_zerados
from diario_zerados as d
inner join plataformas as p
    on d.fk_plataforma = p.id_plataforma
group by p.nome_plataforma
order by total_jogos_zerados desc;

-- 5. Consulta Múltipla com Tabela Associativa: Listar os jogos finalizados que são do gênero 'RPG'
select j.titulo, d.data_finalizacao, d.nota
from diario_zerados as d
inner join jogos as j
    on d.fk_jogo = j.id_jogo
inner join jogo_genero as jg
    on j.id_jogo = jg.fk_jogo
inner join generos as g
    on jg.fk_genero = g.id_genero
where g.nome_genero = 'RPG';