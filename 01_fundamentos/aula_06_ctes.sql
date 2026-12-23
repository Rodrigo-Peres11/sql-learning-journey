
-- ============================================================
-- PROJETO: SQL LEARNING JOURNEY
-- AULA 06: CTEs (COMMON TABLE EXPRESSIONS)
-- BANCO DE DADOS: CHINOOK
-- SGBD: MYSQL
-- ============================================================


-- ============================================================
-- PARTE 01 - FUNDAMENTOS DE CTE
-- ============================================================


-- EXERCICIO 01
-- Enunciado:
-- Calcular o faturamento total de cada cliente utilizando
-- uma CTE chamada Faturamento_Clientes.
-- Exibir CustomerId e Faturamento_Total.
-- Ordenar do maior para o menor faturamento.

WITH Faturamento_Clientes AS (
    SELECT
        CustomerId,
        SUM(Total) AS Faturamento_Total
    FROM Invoice
    GROUP BY CustomerId
)

SELECT
    CustomerId,
    Faturamento_Total
FROM Faturamento_Clientes
ORDER BY Faturamento_Total DESC;


-- ============================================================
-- PARTE 02 - CTE COM FILTROS E SUBQUERIES
-- ============================================================


-- EXERCICIO 02
-- Enunciado:
-- Identificar os clientes cujo faturamento total seja
-- superior a media do faturamento dos clientes.
-- Utilizar uma CTE chamada Faturamento_Clientes para calcular
-- o faturamento individual e outra CTE para calcular a media.
-- Exibir CustomerId e Faturamento_Total.

WITH Faturamento_Clientes AS (
    SELECT
        CustomerId,
        SUM(Total) AS Faturamento_Total
    FROM Invoice
    GROUP BY CustomerId
),

Media_Faturamento AS (
    SELECT
        AVG(Faturamento_Total) AS Media
    FROM Faturamento_Clientes
)

SELECT
    CustomerId,
    Faturamento_Total
FROM Faturamento_Clientes
WHERE Faturamento_Total > (
    SELECT Media
    FROM Media_Faturamento
)
ORDER BY Faturamento_Total DESC;


-- ============================================================
-- PARTE 03 - CTE COM INNER JOIN
-- ============================================================


-- EXERCICIO 03
-- Enunciado:
-- Selecionar os clientes cadastrados no Brasil utilizando
-- uma CTE chamada Clientes_Brasil.
-- Relacionar a CTE com a tabela Invoice.
-- Exibir CustomerId, FirstName, LastName e Total de cada fatura.
-- Ordenar pelo valor da fatura em ordem decrescente.

WITH Clientes_Brasil AS (
    SELECT
        CustomerId,
        FirstName,
        LastName
    FROM Customer
    WHERE Country = 'Brazil'
)

SELECT
    c.CustomerId,
    c.FirstName,
    c.LastName,
    i.Total
FROM Clientes_Brasil AS c
INNER JOIN Invoice AS i
    ON c.CustomerId = i.CustomerId
ORDER BY i.Total DESC;


-- ============================================================
-- PARTE 04 - CTE COM AGREGAÇÕES E JOIN
-- ============================================================


-- EXERCICIO 04
-- Enunciado:
-- Calcular o faturamento total por pais utilizando as tabelas
-- Customer e Invoice.
-- Exibir Pais, Faturamento_Total e Quantidade_Faturas.
-- Ordenar os paises pelo faturamento total, do maior
-- para o menor.

WITH Faturamento_Pais AS (
    SELECT
        c.Country AS Pais,
        SUM(i.Total) AS Faturamento_Total,
        COUNT(i.InvoiceId) AS Quantidade_Faturas
    FROM Customer AS c
    INNER JOIN Invoice AS i
        ON c.CustomerId = i.CustomerId
    GROUP BY c.Country
)

SELECT
    Pais,
    Faturamento_Total,
    Quantidade_Faturas
FROM Faturamento_Pais
ORDER BY Faturamento_Total DESC;


-- ============================================================
-- FIM DA AULA 06
-- ============================================================
