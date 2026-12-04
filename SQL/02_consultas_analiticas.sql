SELECT
    categoria,
    COUNT(*) AS total_chamados
FROM chamados
GROUP BY categoria
ORDER BY total_chamados DESC;-- Quantidade de chamados por status

SELECT
    status,
    COUNT(*) AS total_chamados
FROM chamados
GROUP BY status
ORDER BY total_chamados DESC;-- Quantidade de chamados por canal

SELECT
    canal,
    COUNT(*) AS total_chamados
FROM chamados
GROUP BY canal
ORDER BY total_chamados DESC;-- Quantidade de chamados resolvidos por analista

SELECT
    analista,
    COUNT(*) AS chamados_resolvidos
FROM chamados
WHERE status = 'Resolvido'
GROUP BY analista
ORDER BY chamados_resolvidos DESC;-- Taxa de resolução dos chamados

SELECT
    COUNT(*) AS total_chamados,
    SUM(
        CASE
            WHEN status = 'Resolvido' THEN 1
            ELSE 0
        END
    ) AS total_resolvidos,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN status = 'Resolvido' THEN 1
                ELSE 0
            END
        ) / COUNT(*), 2
    ) AS percentual_resolvidos
FROM chamados;

-- Consulta 06: Tempo médio de primeira resposta

SELECT
    ROUND(
        AVG(
            (julianday(data_primeira_resposta) -
             julianday(data_abertura)) * 1440
        ), 2
    ) AS tempo_medio_resposta_min
FROM chamados
WHERE data_primeira_resposta IS NOT NULL;

-- Consulta 07: Tempo médio de resolução

SELECT
    ROUND(
        AVG(
            (julianday(data_resolucao) -
             julianday(data_abertura)) * 24
        ), 2
    ) AS tempo_medio_resolucao_horas
FROM chamados
WHERE status = 'Resolvido'
AND data_resolucao IS NOT NULL;

-- Consulta 08: Classificação do SLA

SELECT
    CASE
        WHEN data_resolucao IS NULL
            THEN 'Pendente'
        WHEN unixepoch(data_resolucao) -
             unixepoch(data_abertura)
             <= sla_resolucao_horas * 3600
            THEN 'Dentro do SLA'
        ELSE 'Fora do SLA'
    END AS situacao_sla,
    COUNT(*) AS total_chamados
FROM chamados
GROUP BY situacao_sla
ORDER BY total_chamados DESC;

-- Diagnóstico dos campos vazios

SELECT
    COUNT(*) AS total_chamados,
    COUNT(
        CASE WHEN data_resolucao IS NULL
        THEN 1 END
    ) AS campos_nulos,
    COUNT(
        CASE WHEN data_resolucao = ''
        THEN 1 END
    ) AS campos_vazios
FROM chamados;


SELECT
    COUNT(*) AS total_chamados,
    COUNT(
        CASE WHEN data_resolucao IS NULL
        THEN 1 END
    ) AS campos_nulos,
    COUNT(
        CASE WHEN data_resolucao = ''
        THEN 1 END
    ) AS campos_vazios
FROM chamados;


-- Consulta 09: Percentual de cumprimento do SLA

SELECT
    ROUND(
        100.0 * SUM(
            CASE
                WHEN unixepoch(data_resolucao) -
                     unixepoch(data_abertura)
                     <= sla_resolucao_horas * 3600
                THEN 1
                ELSE 0
            END
        ) / COUNT(*), 2
    ) AS percentual_sla
FROM chamados
WHERE status = 'Resolvido'
AND data_resolucao IS NOT NULL;