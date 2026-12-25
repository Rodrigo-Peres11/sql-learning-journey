/*
===============================================================================
PROJETO: SQL LEARNING JOURNEY
AULA 07: WINDOW FUNCTIONS — FUNÇÕES DE JANELA
===============================================================================

Banco de dados : Chinook
SGBD           : MySQL 8.0 ou superior
Ferramenta     : MySQL Workbench

OBJETIVO
Aplicar funções de janela para realizar cálculos e classificações sobre
conjuntos de registros relacionados, preservando as linhas individuais
no resultado da consulta.

CONCEITOS
- OVER(): define a janela utilizada pela função analítica.
- PARTITION BY: divide os registros em grupos para o cálculo.
- ORDER BY: define a sequência dos registros dentro da janela.
- ROW_NUMBER(): numera as linhas sem repetir posições.
- RANK(): atribui posições em um ranking e considera empates.
- SUM() OVER(): permite calcular somas por janela, inclusive acumuladas.
- AVG() OVER(): calcula médias por janela.

===============================================================================
*/


/*
-------------------------------------------------------------------------------
PARTE 01 — ROW_NUMBER()
-------------------------------------------------------------------------------
*/


/*
EXERCÍCIO 01 — ORDENAÇÃO DE FATURAS POR CLIENTE

ENUNCIADO
Utilizar ROW_NUMBER() para numerar as faturas de cada cliente, considerando
a ordem decrescente do valor das faturas.

Apresentar InvoiceId, CustomerId, Total e Numero_Fatura.

A numeração deve começar pela fatura de maior valor de cada cliente.

APLICAÇÃO
Identificar a posição de cada fatura dentro do conjunto de transações
de um cliente.

RESOLUÇÃO
*/

SELECT
    InvoiceId,
    CustomerId,
    Total,
    ROW_NUMBER() OVER (
        PARTITION BY CustomerId
        ORDER BY Total DESC, InvoiceId
    ) AS Numero_Fatura
FROM Invoice
ORDER BY CustomerId, Numero_Fatura;


/*
-------------------------------------------------------------------------------
PARTE 02 — RANK()
-------------------------------------------------------------------------------
*/


/*
EXERCÍCIO 02 — RANKING GERAL DE FATURAS

ENUNCIADO
Utilizar RANK() para criar um ranking geral das faturas, considerando
o valor total de cada uma, da maior para a menor.

Apresentar InvoiceId, CustomerId, Total e Ranking.

APLICAÇÃO
Classificar as faturas por valor e identificar posições iguais quando
houver empate.

RESOLUÇÃO
*/

SELECT
    InvoiceId,
    CustomerId,
    Total,
    RANK() OVER (
        ORDER BY Total DESC
    ) AS Ranking
FROM Invoice
ORDER BY Ranking, InvoiceId;


/*
-------------------------------------------------------------------------------
PARTE 03 — SUM() OVER() E FATURAMENTO ACUMULADO
-------------------------------------------------------------------------------
*/


/*
EXERCÍCIO 03 — FATURAMENTO ACUMULADO POR CLIENTE

ENUNCIADO
Utilizar SUM() OVER() para calcular o faturamento acumulado de cada cliente
ao longo das datas das faturas.

Apresentar InvoiceId, CustomerId, InvoiceDate, Total e
Faturamento_Acumulado.

O cálculo deve reiniciar para cada cliente e considerar a sequência
cronológica das faturas.

APLICAÇÃO
Acompanhar a evolução acumulada do valor das faturas de cada cliente.

RESOLUÇÃO
*/

SELECT
    InvoiceId,
    CustomerId,
    InvoiceDate,
    Total,
    SUM(Total) OVER (
        PARTITION BY CustomerId
        ORDER BY InvoiceDate, InvoiceId
        ROWS BETWEEN UNBOUNDED PRECEDING
                 AND CURRENT ROW
    ) AS Faturamento_Acumulado
FROM Invoice
ORDER BY CustomerId, InvoiceDate, InvoiceId;


/*
-------------------------------------------------------------------------------
PARTE 04 — AVG() OVER() E MÉDIA POR CLIENTE
-------------------------------------------------------------------------------
*/


/*
EXERCÍCIO 04 — MÉDIA DAS FATURAS POR CLIENTE

ENUNCIADO
Utilizar AVG() OVER() para calcular a média dos valores das faturas de
cada cliente.

Apresentar InvoiceId, CustomerId, Total e Media_Faturas.

O resultado deve manter todas as faturas, apresentando a média
correspondente ao cliente em cada registro.

APLICAÇÃO
Comparar cada fatura com a média de valores do respectivo cliente,
mantendo o nível de detalhe das transações.

RESOLUÇÃO
*/

SELECT
    InvoiceId,
    CustomerId,
    Total,
    AVG(Total) OVER (
        PARTITION BY CustomerId
    ) AS Media_Faturas
FROM Invoice
ORDER BY CustomerId, InvoiceId;


/*
===============================================================================
RESUMO DA AULA
===============================================================================

Nesta aula foram praticados:
- Numeração de registros por grupo com ROW_NUMBER().
- Classificação de registros com RANK().
- Cálculo de valores acumulados com SUM() OVER().
- Cálculo de médias por grupo com AVG() OVER().
- Definição de partições com PARTITION BY.
- Ordenação dos registros dentro da janela com ORDER BY.

APLICAÇÕES ANALÍTICAS
Funções de janela permitem criar rankings, cálculos acumulados e médias
por grupo sem reduzir o resultado a uma única linha por agrupamento.
Esses recursos são úteis em análises de desempenho, evolução de indicadores
e comparação entre registros.

REQUISITO DE VERSÃO
As funções de janela utilizadas nesta aula requerem MySQL 8.0 ou superior.

===============================================================================
FIM DA AULA 07
===============================================================================
