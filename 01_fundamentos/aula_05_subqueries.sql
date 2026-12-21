-- ============================================================
-- PROJETO: SQL LEARNING JOURNEY
-- AULA 05: SUBQUERIES (SUBCONSULTAS)
-- BANCO DE DADOS: CHINOOK
-- SGBD: MYSQL
-- ============================================================


-- ============================================================
-- PARTE 01 - SUBQUERIES COM WHERE E IN
-- ============================================================


-- EXERCICIO 01
-- Enunciado:
-- Apresentar todas as faturas cujo valor (Total)
-- seja superior à média de todas as faturas.

SELECT
    InvoiceId AS ID,
    CustomerId AS Cliente,
    Total AS Valor
FROM Invoice
WHERE Total > (
    SELECT AVG(Total)
    FROM Invoice
);


-- EXERCICIO 02
-- Enunciado:
-- Apresentar os clientes que possuem pelo menos uma
-- fatura registrada na tabela Invoice.
-- Exibir CustomerId, FirstName, LastName e Country.

SELECT
    c.CustomerId AS ID_cliente,
    c.FirstName AS Primeiro_nome,
    c.LastName AS Sobrenome,
    c.Country AS Pais
FROM Customer AS c
WHERE c.CustomerId IN (
    SELECT CustomerId
    FROM Invoice
);


-- ============================================================
-- PARTE 02 - SUBQUERIES COM AGREGAÇÕES
-- ============================================================


-- EXERCICIO 03
-- Enunciado:
-- Identificar os clientes cujo faturamento total seja
-- superior ao faturamento médio dos clientes.
-- Exibir CustomerId, FirstName, LastName e Faturamento_Total.

SELECT
    c.CustomerId,
    c.FirstName,
    c.LastName,
    SUM(i.Total) AS Faturamento_Total
FROM Customer AS c
INNER JOIN Invoice AS i
    ON c.CustomerId = i.CustomerId
GROUP BY
    c.CustomerId,
    c.FirstName,
    c.LastName
HAVING SUM(i.Total) > (
    SELECT AVG(Media_Faturamento)
    FROM (
        SELECT
            CustomerId,
            SUM(Total) AS Media_Faturamento
        FROM Invoice
        GROUP BY CustomerId
    ) AS Media_Clientes
)
ORDER BY Faturamento_Total DESC;


-- ============================================================
-- PARTE 03 - SUBQUERIES COM NOT IN
-- ============================================================


-- EXERCICIO 04
-- Enunciado:
-- Identificar os clientes que não possuem nenhuma
-- fatura registrada na tabela Invoice.
-- Exibir CustomerId, FirstName e LastName.

SELECT
    c.CustomerId,
    c.FirstName,
    c.LastName
FROM Customer AS c
WHERE c.CustomerId NOT IN (
    SELECT CustomerId
    FROM Invoice
);


-- ============================================================
-- PARTE 04 - EXERCICIOS COMPLEMENTARES
-- ============================================================


-- EXERCICIO A
-- Enunciado:
-- Identificar os clientes cujo faturamento total seja
-- superior a 40.
-- Exibir CustomerId e Faturamento_Total.

SELECT
    CustomerId,
    SUM(Total) AS Faturamento_Total
FROM Invoice
GROUP BY CustomerId
HAVING SUM(Total) > 40
ORDER BY Faturamento_Total DESC;


-- EXERCICIO B
-- Enunciado:
-- Identificar os clientes que não possuem faturas,
-- utilizando NOT IN e sem utilizar JOIN.
-- Exibir CustomerId e FirstName.

SELECT
    c.CustomerId,
    c.FirstName
FROM Customer AS c
WHERE c.CustomerId NOT IN (
    SELECT CustomerId
    FROM Invoice
);


-- ============================================================
-- FIM DA AULA 05
-- ============================================================