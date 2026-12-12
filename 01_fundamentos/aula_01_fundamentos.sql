/*
=====================================================
PROJETO: SQL LEARNING JOURNEY
AULA: 01 - FUNDAMENTOS SQL
BANCO: CHINOOK
FERRAMENTA: MYSQL WORKBENCH
=====================================================
*/


-- EXERCÍCIO 01
-- Exibir todos os artistas cadastrados

SELECT *
FROM Artist;


-- EXERCÍCIO 02
-- Exibir nome e sobrenome dos clientes

SELECT
    FirstName,
    LastName
FROM Customer;


-- EXERCÍCIO 03
-- Exibir os cinco primeiros registros da tabela Track

SELECT *
FROM Track
LIMIT 5;


-- EXERCÍCIO 04
-- Exibir nome, sobrenome e e-mail dos clientes
-- Utilizar aliases

SELECT
    FirstName AS Nome,
    LastName AS Sobrenome,
    Email AS Email
FROM Customer;
