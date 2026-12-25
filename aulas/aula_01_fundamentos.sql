/* 
===============================================================================
PROJETO: SQL LEARNING JOURNEY
AULA 01: FUNDAMENTOS DE SQL
===============================================================================

Banco de dados : Chinook
SGBD           : MySQL
Ferramenta     : MySQL Workbench

OBJETIVO
Praticar consultas básicas para selecionar informações de tabelas,
definir as colunas retornadas e limitar a quantidade de registros.

CONCEITOS
- SELECT: define as colunas que serão retornadas.
- FROM: indica a tabela consultada.
- AS: define um alias para uma coluna.
- LIMIT: limita a quantidade de registros retornados.

===============================================================================
*/


/*
-------------------------------------------------------------------------------
EXERCÍCIO 01 — CONSULTA DE ARTISTAS
-------------------------------------------------------------------------------

ENUNCIADO
Exibir todos os registros cadastrados na tabela Artist.

APLICAÇÃO
Consulta inicial para conhecer a estrutura e os registros de uma tabela.

RESOLUÇÃO
*/

SELECT *
FROM Artist;


/*
-------------------------------------------------------------------------------
EXERCÍCIO 02 — NOME E SOBRENOME DOS CLIENTES
-------------------------------------------------------------------------------

ENUNCIADO
Exibir o primeiro nome e o sobrenome dos clientes cadastrados na tabela
Customer.

APLICAÇÃO
Selecionar somente os campos necessários para uma análise ou relatório.

RESOLUÇÃO
*/

SELECT
    FirstName,
    LastName
FROM Customer;


/*
-------------------------------------------------------------------------------
EXERCÍCIO 03 — LIMITAÇÃO DE REGISTROS
-------------------------------------------------------------------------------

ENUNCIADO
Exibir os cinco primeiros registros da tabela Track.

APLICAÇÃO
Utilizar LIMIT para restringir a quantidade de linhas retornadas durante
uma consulta exploratória.

RESOLUÇÃO
*/

SELECT *
FROM Track
LIMIT 5;


/*
-------------------------------------------------------------------------------
EXERCÍCIO 04 — ALIASES PARA COLUNAS
-------------------------------------------------------------------------------

ENUNCIADO
Exibir o nome, o sobrenome e o e-mail dos clientes, utilizando aliases
para apresentar nomes mais descritivos no resultado.

APLICAÇÃO
Padronizar os títulos das colunas para facilitar a leitura dos resultados.

RESOLUÇÃO
*/

SELECT
    FirstName AS Nome,
    LastName AS Sobrenome,
    Email AS Email
FROM Customer;


/*
===============================================================================
RESUMO DA AULA
===============================================================================

Nesta aula foram praticados:
- Seleção de colunas e registros com SELECT e FROM.
- Consulta de todos os campos com SELECT *.
- Limitação de resultados com LIMIT.
- Renomeação de colunas com AS.

PRÓXIMA AULA
Filtros e ordenação de dados.

===============================================================================
FIM DA AULA 01
===============================================================================
