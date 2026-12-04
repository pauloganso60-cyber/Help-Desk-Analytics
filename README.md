
# Help Desk Analytics

## Sobre o projeto

Este projeto foi desenvolvido com o objetivo de aplicar conhecimentos de Análise de Dados em um cenário de atendimento Help Desk, conectando minha experiência profissional em suporte técnico com meus estudos na área de dados.

A partir de uma base de 500 chamados simulados, foi desenvolvido um dashboard interativo para acompanhar o desempenho operacional, identificar os principais motivos de atendimento e monitorar indicadores de resolução e cumprimento de SLA.

## Dashboard

![Dashboard Help Desk Analytics](Imagens/dashboard.png)

## Objetivos do projeto

- Monitorar os principais indicadores de atendimento.
- Identificar as categorias com maior volume de chamados.
- Analisar o cumprimento dos prazos de SLA.
- Identificar os canais de atendimento com maior demanda.
- Analisar o volume de chamados resolvidos por analista.
- Acompanhar a evolução diária dos atendimentos.

## Tecnologias utilizadas

| Tecnologia | Aplicação no projeto |
|---|---|
| SQL | Consultas e análise dos dados |
| SQLite | Armazenamento dos registros |
| DBeaver | Gerenciamento do banco de dados |
| Power Query | Tratamento e transformação dos dados |
| DAX | Desenvolvimento de medidas e indicadores |
| Power BI | Construção do dashboard interativo |
| GitHub | Versionamento e documentação |

## Etapas do desenvolvimento

### 1. Preparação dos dados

- Utilização de uma base com 500 chamados simulados.
- Importação dos dados em formato CSV.
- Análise da estrutura e qualidade dos dados.
- Identificação de campos vazios e inconsistências.

### 2. Tratamento dos dados (ETL)

- Padronização dos tipos de dados.
- Tratamento de valores nulos e campos vazios.
- Cálculo do tempo de primeira resposta.
- Cálculo do tempo de resolução dos chamados.
- Classificação dos atendimentos conforme o SLA.

### 3. Análise com SQL

- Criação do banco de dados SQLite.
- Importação dos registros utilizando o DBeaver.
- Desenvolvimento de nove consultas analíticas.
- Correção de inconsistências nos registros.
- Validação dos indicadores de desempenho.

### 4. Desenvolvimento com Power BI

- Criação de nove medidas utilizando DAX.
- Desenvolvimento de cinco gráficos analíticos.
- Implementação de filtros por analista, prioridade e canal.
- Implementação de um botão para limpar filtros.
- Desenvolvimento de uma identidade visual personalizada.
- Validação dos resultados obtidos nas consultas SQL.

## Indicadores de desempenho (KPIs)

| Indicador | Resultado |
|---|---:|
| Total de chamados | 500 |
| Chamados resolvidos | 448 |
| Chamados pendentes | 52 |
| Taxa de resolução | 89,60% |
| Tempo médio de primeira resposta | 67,81 min |
| Tempo médio de resolução | 15,30 h |
| Chamados dentro do SLA | 364 |
| Chamados fora do SLA | 84 |
| Cumprimento do SLA | 81,25% |

O percentual de cumprimento do SLA considera somente os chamados resolvidos, desconsiderando os atendimentos pendentes.

## Principais resultados da análise

- Erros de pagamento representam 22,6% dos chamados, sendo a categoria com maior demanda.
- Portal e WhatsApp concentram 72,8% dos atendimentos.
- O Analista 02 apresentou o maior volume de chamados resolvidos, totalizando 117 registros.
- Entre os chamados resolvidos, 18,75% ultrapassaram o prazo estabelecido pelo SLA.
- A operação apresentou uma taxa de resolução de 89,60%.

Essas informações podem auxiliar na identificação de oportunidades de melhoria, na distribuição das demandas e no acompanhamento do desempenho operacional.

## Estrutura do projeto

```text
Help-Desk-Analytics/
│
├── Dados/
│   └── base_chamados_help_desk.csv
│
├── Imagens/
│   └── dashboard.png
│
├── Power BI/
│   └── Help-Desk-Analytics.pbix
│
├── SQL/
│   ├── 01_criacao_tabela.sql
│   ├── 02_consultas_analiticas.sql
│   └── 03_tratamento_dados.sql
│
├── help_desk_analytics.db
└── README.md
```

## Como executar o projeto

### Power BI

1. Faça o download dos arquivos deste repositório.
2. Abra o arquivo PBIX utilizando o Power BI Desktop.
3. Caso necessário, atualize o caminho da base CSV no Power Query.
4. Explore os indicadores, gráficos e filtros interativos.

### Banco de dados

1. Abra o DBeaver ou outra ferramenta compatível com SQLite.
2. Conecte-se ao arquivo `help_desk_analytics.db`.
3. Execute as consultas disponíveis na pasta SQL.

Para recriar o banco de dados do zero, execute o script 01, importe a base CSV, execute o script 03 para tratamento dos dados e, por fim, as consultas do script 02.

## Desafios e aprendizados

Um dos principais desafios durante o desenvolvimento foi identificar inconsistências relacionadas a campos vazios e valores NULL no banco de dados, que impactavam diretamente a classificação dos chamados conforme o SLA.

A identificação e correção dessas inconsistências, juntamente com a validação dos resultados entre SQL e Power BI, reforçaram a importância da qualidade dos dados para a construção de indicadores confiáveis.

O projeto também possibilitou aprimorar meus conhecimentos em:

- Análise exploratória de dados.
- Tratamento e transformação de dados (ETL).
- Consultas SQL.
- Desenvolvimento de medidas DAX.
- Construção de indicadores de desempenho.
- Visualização de dados e Business Intelligence.

## Considerações finais

Este projeto faz parte da minha jornada de desenvolvimento profissional e transição para a área de Análise de Dados, colocando em prática conhecimentos técnicos aplicados a um cenário relacionado à minha experiência profissional.

Todos os dados utilizados são simulados e possuem finalidade exclusivamente educacional e demonstrativa.
