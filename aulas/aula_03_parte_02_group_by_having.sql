/*
===============================================================================
PROJETO: SQL LEARNING JOURNEY
AULA 03: FUNÇÕES DE AGREGAÇÃO
PARTE 02: GROUP BY E HAVING
===============================================================================

Banco de dados : Chinook
SGBD           : MySQL
Ferramenta     : MySQL Workbench

OBJETIVO
Agrupar registros para calcular indicadores por cliente e aplicar filtros
antes e depois da agregação.

CONCEITOS
- WHERE: filtra registros antes do agrupamento.
- GROUP BY: agrupa registros com valores correspondentes.
- HAVING: filtra grupos após a agregação.
- COUNT(): contabiliza registros.
- SUM(): soma valores.
- AVG(): calcula médias.

===============================================================================
*/


/*
-------------------------------------------------------------------------------
EXERCÍCIO 01 — FATURAMENTO POR CLIENTE
-------------------------------------------------------------------------------

ENUNCIADO
Na tabela Invoice, apresentar o CustomerId e o faturamento total de cada
cliente.

APLICAÇÃO
Consolidar o valor das faturas por cliente.

RESOLUÇÃO
*/

SELECT
    CustomerId,
    SUM(Total) AS Faturamento_Total
FROM Invoice
GROUP BY CustomerId;


/*
-------------------------------------------------------------------------------
EXERCÍCIO 02 — QUANTIDADE DE FATURAS POR CLIENTE
-------------------------------------------------------------------------------

ENUNCIADO
Apresentar o CustomerId e a quantidade de faturas de cada cliente.

APLICAÇÃO
Mensurar o volume de transações por cliente.

RESOLUÇÃO
*/

SELECT
    CustomerId,
    COUNT(*) AS Quantidade_Faturas
FROM Invoice
GROUP BY CustomerId;


/*
-------------------------------------------------------------------------------
EXERCÍCIO 03 — TICKET MÉDIO POR CLIENTE
-------------------------------------------------------------------------------

ENUNCIADO
Apresentar o CustomerId e o valor médio das faturas de cada cliente.

APLICAÇÃO
Comparar o valor médio das transações entre clientes.

RESOLUÇÃO
*/

SELECT
    CustomerId,
    AVG(Total) AS Ticket_Medio
FROM Invoice
GROUP BY CustomerId;


/*
-------------------------------------------------------------------------------
EXERCÍCIO 04 — CLIENTES COM FATURAMENTO SUPERIOR A 40
-------------------------------------------------------------------------------

ENUNCIADO
Identificar os clientes cujo faturamento total seja superior a 40.

APLICAÇÃO
Selecionar clientes que ultrapassam um limite de faturamento definido.

RESOLUÇÃO
*/

SELECT
    CustomerId,
    SUM(Total) AS Faturamento_Total
FROM Invoice
GROUP BY CustomerId
HAVING SUM(Total) > 40;


/*
-------------------------------------------------------------------------------
EXERCÍCIO 05 — ANÁLISE CONSOLIDADA POR CLIENTE
-------------------------------------------------------------------------------

ENUNCIADO
Apresentar, para cada cliente:
1. CustomerId.
2. Quantidade de faturas.
3. Faturamento total.
4. Ticket médio.

REGRAS
- Considerar somente faturas com valor superior a 5.
- Apresentar somente clientes cujo faturamento total, após esse filtro,
  seja superior a 40.

APLICAÇÃO
Combinar filtros de registros e de grupos para construir indicadores
consolidados por cliente.

RESOLUÇÃO
*/

SELECT
    CustomerId,
    COUNT(*) AS Quantidade_Faturas,
    SUM(Total) AS Faturamento_Total,
    AVG(Total) AS Ticket_Medio
FROM Invoice
WHERE Total > 5
GROUP BY CustomerId
HAVING SUM(Total) > 40;


/*
===============================================================================
RESUMO DA AULA
===============================================================================

Nesta etapa foram praticados:
- Agrupamento de registros com GROUP BY.
- Filtragem prévia dos registros com WHERE.
- Filtragem dos grupos com HAVING.
- Uso combinado de COUNT(), SUM() e AVG().

APLICAÇÕES ANALÍTICAS
Esses recursos permitem calcular faturamento, volume de transações e ticket
médio por cliente, além de selecionar grupos que atendam a critérios
específicos.

CONTEÚDO CONSOLIDADO NA AULA 03
- Funções de agregação: COUNT(), SUM(), AVG(), MIN() e MAX().
- Agrupamento: GROUP BY.
- Filtros: WHERE e HAVING.

PRÓXIMA AULA
Relacionamento entre tabelas com JOIN.

===============================================================================
FIM DA AULA 03 — PARTE 02
===============================================================================
