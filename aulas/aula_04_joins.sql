
-- ============================================================
-- PROJETO: SQL LEARNING JOURNEY
-- AULA 04: RELACIONAMENTOS E JOIN
-- BANCO DE DADOS: CHINOOK
-- SGBD: MYSQL
-- ============================================================

-- ============================================================
-- PARTE 01 - INNER JOIN
-- ============================================================

-- EXERCICIO 01
-- Enunciado:
-- Apresentar CustomerId, FirstName, LastName, InvoiceId e Total,
-- relacionando Customer e Invoice.

SELECT
    c.CustomerId AS Id_cliente,
    c.FirstName AS Nome,
    c.LastName AS Sobrenome,
    i.InvoiceId AS ID_Fatura,
    i.Total AS Total
FROM Customer AS c
INNER JOIN Invoice AS i
    ON c.CustomerId = i.CustomerId;


-- EXERCICIO 02
-- Enunciado:
-- Apresentar nome, sobrenome, país e valor da fatura
-- dos clientes que moram no Brasil.

SELECT
    c.FirstName AS Nome,
    c.LastName AS Sobrenome,
    c.Country AS Pais,
    i.Total AS Fatura
FROM Customer AS c
INNER JOIN Invoice AS i
    ON c.CustomerId = i.CustomerId
WHERE c.Country = 'Brazil';


-- EXERCICIO 03
-- Enunciado:
-- Apresentar o faturamento total por cliente,
-- ordenando do maior para o menor faturamento.

SELECT
    c.CustomerId AS Id_cliente,
    c.FirstName AS Nome,
    c.LastName AS Sobrenome,
    SUM(i.Total) AS Faturamento_Total
FROM Customer AS c
INNER JOIN Invoice AS i
    ON c.CustomerId = i.CustomerId
GROUP BY
    c.CustomerId,
    c.FirstName,
    c.LastName
ORDER BY Faturamento_Total DESC;


-- ============================================================
-- PARTE 02 - LEFT JOIN
-- ============================================================

-- EXERCICIO 01
-- Enunciado:
-- Apresentar todos os clientes cadastrados,
-- incluindo aqueles que não possuem faturas.

SELECT
    c.CustomerId AS ID,
    c.FirstName AS Nome,
    c.LastName AS Sobrenome,
    i.InvoiceId AS Fatura_ID,
    i.Total AS Total
FROM Customer AS c
LEFT JOIN Invoice AS i
    ON c.CustomerId = i.CustomerId;


-- EXERCICIO 02
-- Enunciado:
-- Identificar os clientes que nunca realizaram compras.

SELECT
    c.CustomerId AS ID,
    c.FirstName AS Nome,
    c.LastName AS Sobrenome
FROM Customer AS c
LEFT JOIN Invoice AS i
    ON c.CustomerId = i.CustomerId
WHERE i.InvoiceId IS NULL;


-- EXERCICIO 03
-- Enunciado:
-- Apresentar todos os clientes e seu faturamento total,
-- incluindo clientes sem faturas, com faturamento igual a zero.

SELECT
    c.CustomerId AS ID,
    c.FirstName AS Nome,
    c.LastName AS Sobrenome,
    COALESCE(SUM(i.Total), 0) AS Faturamento_Total
FROM Customer AS c
LEFT JOIN Invoice AS i
    ON c.CustomerId = i.CustomerId
GROUP BY
    c.CustomerId,
    c.FirstName,
    c.LastName
ORDER BY Faturamento_Total DESC;


-- ============================================================
-- FIM DA AULA 04
-- ============================================================
