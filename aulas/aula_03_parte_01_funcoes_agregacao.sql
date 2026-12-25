/*
===============================================================================
PROJETO: SQL LEARNING JOURNEY
AULA 03: FUNÇÕES DE AGREGAÇÃO
PARTE 01: COUNT(), SUM(), AVG(), MIN() E MAX()
===============================================================================

Banco de dados : Chinook
SGBD           : MySQL
Ferramenta     : MySQL Workbench

OBJETIVO
Utilizar funções de agregação para consolidar informações e calcular
indicadores a partir dos registros da tabela Invoice.

CONCEITOS
- COUNT(): contabiliza registros.
- SUM(): soma valores.
- AVG(): calcula a média.
- MIN(): identifica o menor valor.
- MAX(): identifica o maior valor.

===============================================================================
*/


/*
-------------------------------------------------------------------------------
EXERCÍCIO 01 — QUANTIDADE DE FATURAS
-------------------------------------------------------------------------------

ENUNCIADO
Contar a quantidade de faturas registradas na tabela Invoice.

APLICAÇÃO
Mensurar o volume de transações registradas.

RESOLUÇÃO
*/

SELECT
    COUNT(*) AS Quantidade_Faturas
FROM Invoice;


/*
-------------------------------------------------------------------------------
EXERCÍCIO 02 — FATURAMENTO TOTAL
-------------------------------------------------------------------------------

ENUNCIADO
Calcular o faturamento total considerando os valores registrados na coluna
Total da tabela Invoice.

APLICAÇÃO
Consolidar o valor financeiro das faturas.

RESOLUÇÃO
*/

SELECT
    SUM(Total) AS Faturamento_Total
FROM Invoice;


/*
-------------------------------------------------------------------------------
EXERCÍCIO 03 — VALOR MÉDIO DAS FATURAS
-------------------------------------------------------------------------------

ENUNCIADO
Calcular o valor médio das faturas registradas na tabela Invoice.

APLICAÇÃO
Obter o valor médio por transação, utilizado como indicador de ticket médio.

RESOLUÇÃO
*/

SELECT
    AVG(Total) AS Ticket_Medio
FROM Invoice;


/*
-------------------------------------------------------------------------------
EXERCÍCIO 04 — MENOR E MAIOR FATURA
-------------------------------------------------------------------------------

ENUNCIADO
Identificar o menor e o maior valor de fatura registrado na tabela Invoice.

APLICAÇÃO
Conhecer os limites de valor das transações registradas.

RESOLUÇÃO
*/

SELECT
    MIN(Total) AS Menor_Fatura,
    MAX(Total) AS Maior_Fatura
FROM Invoice;


/*
-------------------------------------------------------------------------------
EXERCÍCIO 05 — CONSOLIDAÇÃO DE INDICADORES
-------------------------------------------------------------------------------

ENUNCIADO
Criar uma única consulta que apresente:
1. Quantidade de faturas.
2. Faturamento total.
3. Ticket médio.
4. Menor valor de fatura.
5. Maior valor de fatura.

APLICAÇÃO
Consolidar diferentes métricas em uma única consulta, como em uma visão
resumida de indicadores.

RESOLUÇÃO
*/

SELECT
    COUNT(*) AS Quantidade_Faturas,
    SUM(Total) AS Faturamento_Total,
    AVG(Total) AS Ticket_Medio,
    MIN(Total) AS Menor_Fatura,
    MAX(Total) AS Maior_Fatura
FROM Invoice;


/*
===============================================================================
RESUMO DA AULA
===============================================================================

Nesta etapa foram praticadas as funções:
- COUNT(): contagem de registros.
- SUM(): soma de valores.
- AVG(): cálculo de média.
- MIN(): menor valor.
- MAX(): maior valor.

APLICAÇÕES ANALÍTICAS
As funções de agregação permitem consolidar volumes e valores financeiros,
calcular médias e construir indicadores que podem ser utilizados em análises
e relatórios gerenciais.

PRÓXIMA ETAPA
Aula 03 — Parte 02: GROUP BY e HAVING.

===============================================================================
FIM DA AULA 03 — PARTE 01
===============================================================================
