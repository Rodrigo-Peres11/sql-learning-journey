/*
===============================================================================
PROJETO: SQL LEARNING JOURNEY
AULA 04: RELACIONAMENTO ENTRE TABELAS — JOIN
===============================================================================

Banco de dados : Chinook
SGBD           : MySQL
Ferramenta     : MySQL Workbench

OBJETIVO
Relacionar informações de diferentes tabelas para ampliar o contexto
das consultas e desenvolver análises por cliente e fatura.

CONCEITOS
- INNER JOIN: retorna registros com correspondência nas duas tabelas.
- LEFT JOIN: retorna todos os registros da tabela à esquerda e as
  correspondências encontradas na tabela à direita.
- ON: define a condição de relacionamento.
- COALESCE(): substitui valores NULL por um valor informado.

===============================================================================
*/


/*
-------------------------------------------------------------------------------
PARTE 01 — INNER JOIN
-------------------------------------------------------------------------------
*/


/*
EXERCÍCIO 01 — CLIENTES E SUAS FATURAS

ENUNCIADO
Relacionar as tabelas Customer e Invoice e apresentar:
CustomerId, FirstName, LastName, InvoiceId e Total.

APLICAÇÃO
Combinar dados cadastrais dos clientes com informações de suas faturas.

RESOLUÇÃO
*/

SELECT
    c.CustomerId AS ID_Cliente,
    c.FirstName AS Nome,
    c.LastName AS Sobrenome,
    i.InvoiceId AS ID_Fatura,
    i.Total AS Valor_Fatura
FROM Customer AS c
INNER JOIN Invoice AS i
    ON c.CustomerId = i.CustomerId;


/*
EXERCÍCIO 02 — FATURAS DE CLIENTES DO BRASIL

ENUNCIADO
Apresentar nome, sobrenome, país e valor da fatura dos clientes que moram
no Brasil.

APLICAÇÃO
Relacionar dados de clientes e faturas e segmentar o resultado por país.

RESOLUÇÃO
*/

SELECT
    c.FirstName AS Nome,
    c.LastName AS Sobrenome,
    c.Country AS Pais,
    i.Total AS Valor_Fatura
FROM Customer AS c
INNER JOIN Invoice AS i
    ON c.CustomerId = i.CustomerId
WHERE c.Country = 'Brazil';


/*
EXERCÍCIO 03 — FATURAMENTO TOTAL POR CLIENTE

ENUNCIADO
Apresentar o faturamento total por cliente, ordenando os resultados do
maior para o menor faturamento.

APLICAÇÃO
Consolidar valores de faturas por cliente utilizando relacionamento
entre tabelas e agregação.

RESOLUÇÃO
*/

SELECT
    c.CustomerId AS ID_Cliente,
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


/*
-------------------------------------------------------------------------------
PARTE 02 — LEFT JOIN
-------------------------------------------------------------------------------
*/


/*
EXERCÍCIO 04 — TODOS OS CLIENTES E SUAS FATURAS

ENUNCIADO
Apresentar todos os clientes cadastrados, incluindo aqueles que não possuem
faturas registradas.

APLICAÇÃO
Preservar os registros da tabela Customer mesmo quando não houver
correspondência na tabela Invoice.

RESOLUÇÃO
*/

SELECT
    c.CustomerId AS ID_Cliente,
    c.FirstName AS Nome,
    c.LastName AS Sobrenome,
    i.InvoiceId AS ID_Fatura,
    i.Total AS Valor_Fatura
FROM Customer AS c
LEFT JOIN Invoice AS i
    ON c.CustomerId = i.CustomerId;


/*
EXERCÍCIO 05 — CLIENTES SEM FATURAS

ENUNCIADO
Identificar os clientes que não possuem nenhuma fatura registrada.

APLICAÇÃO
Localizar registros sem correspondência entre as tabelas relacionadas.

RESOLUÇÃO
*/

SELECT
    c.CustomerId AS ID_Cliente,
    c.FirstName AS Nome,
    c.LastName AS Sobrenome
FROM Customer AS c
LEFT JOIN Invoice AS i
    ON c.CustomerId = i.CustomerId
WHERE i.InvoiceId IS NULL;


/*
EXERCÍCIO 06 — FATURAMENTO TOTAL DE TODOS OS CLIENTES

ENUNCIADO
Apresentar todos os clientes e seu faturamento total, incluindo clientes
sem faturas, para os quais o faturamento deve ser apresentado como zero.

APLICAÇÃO
Combinar LEFT JOIN, agregação e tratamento de valores NULL para preservar
todos os clientes no resultado.

RESOLUÇÃO
*/

SELECT
    c.CustomerId AS ID_Cliente,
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


/*
===============================================================================
RESUMO DA AULA
===============================================================================

Nesta aula foram praticados:
- Relacionamento entre tabelas com INNER JOIN.
- Preservação dos registros da tabela à esquerda com LEFT JOIN.
- Definição de condições de relacionamento com ON.
- Identificação de registros sem correspondência com IS NULL.
- Tratamento de valores NULL com COALESCE().
- Agregação de valores após o relacionamento entre tabelas.

APLICAÇÕES ANALÍTICAS
JOINs permitem combinar informações distribuídas em diferentes tabelas,
possibilitando análises por cliente, transação e outras dimensões.

===============================================================================
FIM DA AULA 04
===============================================================================
