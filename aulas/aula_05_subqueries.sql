/*
===============================================================================
PROJETO: SQL LEARNING JOURNEY
AULA 05: SUBQUERIES — SUBCONSULTAS
===============================================================================

Banco de dados : Chinook
SGBD           : MySQL
Ferramenta     : MySQL Workbench

OBJETIVO
Utilizar consultas internas para gerar valores de referência, filtrar
registros e comparar resultados agregados.

CONCEITOS
- Subquery: consulta SQL inserida dentro de outra consulta.
- IN: verifica se um valor está presente no resultado de uma consulta.
- NOT IN: verifica se um valor não está presente no resultado.
- Subquery escalar: retorna um único valor.
- Tabela derivada: subconsulta utilizada como fonte de dados no FROM.

===============================================================================
*/


/*
-------------------------------------------------------------------------------
PARTE 01 — SUBQUERIES COM WHERE E IN
-------------------------------------------------------------------------------
*/


/*
EXERCÍCIO 01 — FATURAS ACIMA DA MÉDIA GERAL

ENUNCIADO
Apresentar as faturas cujo valor seja superior à média de todas as faturas.

APLICAÇÃO
Comparar cada transação com uma referência calculada a partir do conjunto
total de registros.

RESOLUÇÃO
*/

SELECT
    InvoiceId AS ID_Fatura,
    CustomerId AS ID_Cliente,
    Total AS Valor_Fatura
FROM Invoice
WHERE Total > (
    SELECT AVG(Total)
    FROM Invoice
);


/*
EXERCÍCIO 02 — CLIENTES COM FATURAS REGISTRADAS

ENUNCIADO
Apresentar os clientes que possuem pelo menos uma fatura registrada na
tabela Invoice. Exibir CustomerId, FirstName, LastName e Country.

APLICAÇÃO
Selecionar clientes com base na existência de registros relacionados
em outra tabela.

RESOLUÇÃO
*/

SELECT
    c.CustomerId AS ID_Cliente,
    c.FirstName AS Nome,
    c.LastName AS Sobrenome,
    c.Country AS Pais
FROM Customer AS c
WHERE c.CustomerId IN (
    SELECT CustomerId
    FROM Invoice
);


/*
-------------------------------------------------------------------------------
PARTE 02 — SUBQUERIES COM AGREGAÇÕES
-------------------------------------------------------------------------------
*/


/*
EXERCÍCIO 03 — CLIENTES ACIMA DO FATURAMENTO MÉDIO

ENUNCIADO
Identificar os clientes cujo faturamento total seja superior à média
do faturamento total dos clientes.

Exibir CustomerId, FirstName, LastName e Faturamento_Total.

APLICAÇÃO
Comparar o faturamento individual de cada cliente com a média dos
faturamentos calculados por cliente.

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


/*
-------------------------------------------------------------------------------
PARTE 03 — SUBQUERIES COM NOT IN
-------------------------------------------------------------------------------
*/


/*
EXERCÍCIO 04 — CLIENTES SEM FATURAS

ENUNCIADO
Identificar os clientes que não possuem nenhuma fatura registrada na tabela
Invoice. Exibir CustomerId, FirstName e LastName.

APLICAÇÃO
Selecionar registros da tabela Customer que não aparecem no conjunto de
identificadores retornado pela consulta interna.

RESOLUÇÃO
*/

SELECT
    c.CustomerId AS ID_Cliente,
    c.FirstName AS Nome,
    c.LastName AS Sobrenome
FROM Customer AS c
WHERE c.CustomerId NOT IN (
    SELECT CustomerId
    FROM Invoice
);


/*
-------------------------------------------------------------------------------
PARTE 04 — EXERCÍCIOS COMPLEMENTARES
-------------------------------------------------------------------------------
*/


/*
EXERCÍCIO 05 — CLIENTES COM FATURAMENTO SUPERIOR A 40

ENUNCIADO
Identificar os clientes cujo faturamento total seja superior a 40.
Exibir CustomerId e Faturamento_Total.

APLICAÇÃO
Praticar a consolidação de valores por cliente. Este exercício reforça
GROUP BY e HAVING em um contexto complementar à aula de agregações.

RESOLUÇÃO
*/

SELECT
    CustomerId AS ID_Cliente,
    SUM(Total) AS Faturamento_Total
FROM Invoice
GROUP BY CustomerId
HAVING SUM(Total) > 40
ORDER BY Faturamento_Total DESC;


/*
EXERCÍCIO 06 — CLIENTES SEM FATURAS UTILIZANDO NOT IN

ENUNCIADO
Identificar os clientes que não possuem faturas, utilizando NOT IN e sem
utilizar JOIN. Exibir CustomerId e FirstName.

APLICAÇÃO
Reforçar o uso de uma subquery com NOT IN para filtrar registros sem
correspondência no conjunto consultado.

RESOLUÇÃO
*/

SELECT
    c.CustomerId AS ID_Cliente,
    c.FirstName AS Nome
FROM Customer AS c
WHERE c.CustomerId NOT IN (
    SELECT CustomerId
    FROM Invoice
);


/*
===============================================================================
RESUMO DA AULA
===============================================================================

Nesta aula foram praticados:
- Subqueries utilizadas em condições WHERE.
- Uso de IN e NOT IN.
- Comparação de valores com resultados de consultas internas.
- Subqueries escalares com funções de agregação.
- Tabelas derivadas utilizadas no FROM.
- Combinação de subqueries com GROUP BY e HAVING.

APLICAÇÕES ANALÍTICAS
Subqueries permitem criar referências calculadas e filtrar registros com
base em resultados obtidos por outras consultas, apoiando análises e
comparações entre grupos.

OBSERVAÇÃO
Os exercícios 05 e 06 são complementares e reforçam conceitos já praticados
em aulas anteriores, agora aplicados em consultas independentes.

===============================================================================
FIM DA AULA 05
===============================================================================
