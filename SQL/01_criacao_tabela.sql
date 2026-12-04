-- Projeto: Help Desk Analytics
-- Banco de dados: SQLite
-- Objetivo: Criar a estrutura da tabela de chamados

CREATE TABLE IF NOT EXISTS chamados (
    id_chamado TEXT PRIMARY KEY NOT NULL,
    data_abertura TEXT NOT NULL,
    data_primeira_resposta TEXT,
    data_resolucao TEXT,
    status TEXT NOT NULL,
    prioridade TEXT NOT NULL,
    categoria TEXT NOT NULL,
    canal TEXT NOT NULL,
    analista TEXT,
    sla_resolucao_horas INTEGER NOT NULL
);