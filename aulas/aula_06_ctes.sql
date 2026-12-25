/*
===============================================================================
PROJETO: SQL LEARNING JOURNEY
AULA 06: CTEs — COMMON TABLE EXPRESSIONS
===============================================================================

Banco de dados : Chinook
SGBD           : MySQL 8.0 ou superior
Ferramenta     : MySQL Workbench

OBJETIVO
Organizar consultas SQL em etapas nomeadas, facilitando a leitura,
a manutenção e a reutilização lógica de resultados intermediários.

CONCEITOS
- WITH: inicia a definição de uma CTE.
- CTE: expressão de tabela comum, nomeada e utilizada pela consulta
  principal.
- Múltiplas CTEs: permitem separar cálculos em etapas lógicas.
- CTE com JOIN: permite relacionar o resultado de uma CTE a outras tabelas.

===============================================================================
*/


/*
-------------------------------------------------------------------------------
PARTE 01 — FUNDAMENTOS DE CTE
-------------------------------------------------------------------------------
*/


/*
EXERCÍCIO 01 — FATURAMENTO TOTAL POR CLIENTE

ENUNCIADO
Calcular o faturamento total de cada cliente utilizando uma CTE chamada
Faturamento_Clientes.

Exibir CustomerId e Faturamento_Total, ordenando do maior para o menor
faturamento.

APLICAÇÃO
Separar o cálculo de agregação da consulta responsável por apresentar
e ordenar os resultados.

RESOLUÇÃO
*/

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


/*
-------------------------------------------------------------------------------
PARTE 02 — CTEs COM FILTROS E AGREGAÇÕES
-------------------------------------------------------------------------------
*/


/*
EXERCÍCIO 02 — CLIENTES ACIMA DA MÉDIA DE FATURAMENTO

ENUNCIADO
Identificar os clientes cujo faturamento total seja superior à média
do faturamento dos clientes.

Utilizar uma CTE chamada Faturamento_Clientes para calcular o faturamento
individual e outra CTE chamada Media_Faturamento para calcular a média.

Exibir CustomerId e Faturamento_Total.

APLICAÇÃO
Dividir a análise em etapas: primeiro calcular o faturamento por cliente,
depois calcular a média e, por fim, filtrar os clientes acima dessa média.

RESOLUÇÃO
*/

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


/*
-------------------------------------------------------------------------------
PARTE 03 — CTE COM INNER JOIN
-------------------------------------------------------------------------------
*/


/*
EXERCÍCIO 03 — FATURAS DE CLIENTES DO BRASIL

ENUNCIADO
Selecionar os clientes cadastrados no Brasil utilizando uma CTE chamada
Clientes_Brasil.

Relacionar a CTE com a tabela Invoice e exibir CustomerId, FirstName,
LastName e Total de cada fatura, ordenando pelo valor da fatura em ordem
decrescente.

APLICAÇÃO
Criar um conjunto intermediário de clientes filtrados e utilizá-lo para
consultar as respectivas faturas.

RESOLUÇÃO
*/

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
    i.Total AS Valor_Fatura
FROM Clientes_Brasil AS c
INNER JOIN Invoice AS i
    ON c.CustomerId = i.CustomerId
ORDER BY i.Total DESC;


/*
-------------------------------------------------------------------------------
PARTE 04 — CTE COM AGREGAÇÕES E JOIN
-------------------------------------------------------------------------------
*/


/*
EXERCÍCIO 04 — FATURAMENTO E QUANTIDADE DE FATURAS POR PAÍS

ENUNCIADO
Calcular o faturamento total e a quantidade de faturas por país utilizando
as tabelas Customer e Invoice.

Exibir Pais, Faturamento_Total e Quantidade_Faturas, ordenando os países
pelo faturamento total, do maior para o menor.

APLICAÇÃO
Consolidar indicadores por país a partir do relacionamento entre dados
cadastrais e transacionais.

RESOLUÇÃO
*/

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


/*
===============================================================================
RESUMO DA AULA
===============================================================================

Nesta aula foram praticados:
- Definição de CTEs com WITH.
- Organização de consultas em etapas nomeadas.
- Utilização de múltiplas CTEs na mesma consulta.
- Aplicação de filtros sobre resultados intermediários.
- Relacionamento de CTEs com outras tabelas.
- Agregação de indicadores por país.

APLICAÇÕES ANALÍTICAS
CTEs ajudam a estruturar consultas com várias etapas de transformação,
facilitando a leitura e a manutenção de análises mais elaboradas.

REQUISITO DE VERSÃO
As consultas desta aula utilizam CTEs e requerem MySQL 8.0 ou superior.

===============================================================================
FIM DA AULA 06
===============================================================================
