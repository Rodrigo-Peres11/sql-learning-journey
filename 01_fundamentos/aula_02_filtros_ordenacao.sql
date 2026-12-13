
/*
===============================================================================
SQL LEARNING JOURNEY
AULA 02 - FILTROS E ORDENACAO DE DADOS
===============================================================================

Banco de dados: Chinook
SGBD: MySQL
Ferramenta: MySQL Workbench

OBJETIVO:
Praticar comandos de filtragem e ordenacao de dados utilizando:
- WHERE
- AND
- IN
- BETWEEN
- LIKE
- ORDER BY
- ASC
- DESC

Autor: Rodrigo
===============================================================================
*/


/*
===============================================================================
EXERCICIO 01 - CLIENTES CADASTRADOS NO BRASIL
===============================================================================

ENUNCIADO:
Na tabela Customer, exiba todos os clientes que estao cadastrados
no pais Brazil.

RESOLUCAO:
*/

SELECT *
FROM Customer
WHERE Country = 'Brazil';


/*
===============================================================================
EXERCICIO 02 - CLIENTES DE SAO PAULO
===============================================================================

ENUNCIADO:
Na tabela Customer, exiba FirstName, LastName e Country dos clientes
que moram no Brasil, especificamente na cidade de Sao Paulo.

RESOLUCAO:
*/

SELECT
    FirstName AS Nome,
    LastName AS Sobrenome,
    Country AS Pais
FROM Customer
WHERE Country = 'Brazil'
  AND City = 'São Paulo';


/*
===============================================================================
EXERCICIO 03 - CLIENTES DE PAISES ESPECIFICOS
===============================================================================

ENUNCIADO:
Na tabela Customer, exiba todos os clientes que moram no Brasil,
Canada ou Alemanha.

RESOLUCAO:
*/

SELECT *
FROM Customer
WHERE Country IN ('Brazil', 'Canada', 'Germany');


/*
===============================================================================
EXERCICIO 04 - FATURAS DENTRO DE UM INTERVALO DE VALORES
===============================================================================

ENUNCIADO:
Na tabela Invoice, exiba todas as faturas cujo valor total esteja
entre 10 e 20.

RESOLUCAO:
*/

SELECT *
FROM Invoice
WHERE Total BETWEEN 10 AND 20;


/*
===============================================================================
EXERCICIO 05 - CLIENTES COM NOMES INICIADOS PELA LETRA M
===============================================================================

ENUNCIADO:
Na tabela Customer, exiba o primeiro nome dos clientes cujo nome
comeca com a letra M.

RESOLUCAO:
*/

SELECT
    FirstName AS Nome
FROM Customer
WHERE FirstName LIKE 'M%';


/*
===============================================================================
EXERCICIO 06 - CLIENTES DO BRASIL OU ARGENTINA
===============================================================================

ENUNCIADO:
Na tabela Customer, exiba todos os clientes que moram no Brasil
ou na Argentina.

RESOLUCAO:
*/

SELECT *
FROM Customer
WHERE Country IN ('Brazil', 'Argentina');


/*
===============================================================================
EXERCICIO 07 - MAIORES FATURAS
===============================================================================

ENUNCIADO:
Na tabela Invoice, exiba InvoiceId, CustomerId e Total,
ordenando os resultados do maior para o menor valor de fatura.

RESOLUCAO:
*/

SELECT
    InvoiceId,
    CustomerId,
    Total
FROM Invoice
ORDER BY Total DESC;


/*
===============================================================================
EXERCICIO 08 - FATURAS SUPERIORES A 10, ORDENADAS POR DATA
===============================================================================

ENUNCIADO:
Na tabela Invoice, exiba InvoiceId, CustomerId, InvoiceDate e Total
das faturas com valor superior a 10, ordenando os resultados pela
data da fatura em ordem decrescente.

RESOLUCAO:
*/

SELECT
    InvoiceId,
    CustomerId,
    InvoiceDate,
    Total
FROM Invoice
WHERE Total > 10
ORDER BY InvoiceDate DESC;


/*
===============================================================================
RESUMO DA AULA 02
===============================================================================

EXERCICIOS REALIZADOS: 8
EXERCICIOS CORRETOS: 8
APROVEITAMENTO: 100%

CONCEITOS PRATICADOS:

1. WHERE    - Filtragem de registros.
2. AND      - Combinacao de condicoes.
3. IN       - Selecao de multiplos valores.
4. BETWEEN  - Filtragem por intervalo.
5. LIKE     - Pesquisa por padroes de texto.
6. ORDER BY - Ordenacao dos resultados.
7. DESC     - Ordenacao decrescente.

PROXIMA AULA:
Funcoes de agregacao e agrupamento de dados:
COUNT(), SUM(), AVG(), MIN(), MAX(), GROUP BY e HAVING.

===============================================================================
FIM DA AULA 02
===============================================================================
*/
