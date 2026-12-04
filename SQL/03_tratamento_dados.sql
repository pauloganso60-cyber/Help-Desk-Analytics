-- Projeto: Help Desk Analytics
-- Objetivo: Tratamento e padronização dos dados

-- Corrigir datas de resolução vazias
UPDATE chamados
SET data_resolucao = NULL
WHERE data_resolucao = '';

-- Corrigir datas de primeira resposta vazias
UPDATE chamados
SET data_primeira_resposta = NULL
WHERE data_primeira_resposta = '';

-- Corrigir analistas não atribuídos
UPDATE chamados
SET analista = NULL
WHERE analista = '';