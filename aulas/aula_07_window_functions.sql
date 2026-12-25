
-- ============================================================
-- PROJETO: SQL LEARNING JOURNEY
-- AULA 07: WINDOW FUNCTIONS (FUNÇÕES DE JANELA)
-- BANCO DE DADOS: CHINOOK
-- SGBD: MYSQL
-- ============================================================


-- ============================================================
-- PARTE 01 - ROW_NUMBER()
-- ============================================================

-- EXERCICIO 01
-- Enunciado:
-- Utilize a função ROW_NUMBER() para numerar as faturas
-- de cada cliente, considerando a ordem decrescente do
-- valor das faturas.
--
-- Apresente as seguintes informações:
-- InvoiceId, CustomerId, Total e Numero_Fatura.
--
-- A numeração deve começar pela fatura de maior valor
-- de cada cliente.

SELECT
    InvoiceId,
    CustomerId,
    Total,
    ROW_NUMBER() OVER (
        PARTITION BY CustomerId
        ORDER BY Total DESC
    ) AS Numero_Fatura
FROM Invoice
ORDER BY CustomerId, Numero_Fatura;


-- ============================================================
-- PARTE 02 - RANK()
-- ============================================================

-- EXERCICIO 02
-- Enunciado:
-- Utilize a função RANK() para criar um ranking geral
-- das faturas, considerando o valor total de cada uma,
-- da maior para a menor.
--
-- Apresente as seguintes informações:
-- InvoiceId, CustomerId, Total e Ranking.

SELECT
    InvoiceId,
    CustomerId,
    Total,
    RANK() OVER (
        ORDER BY Total DESC
    ) AS Ranking
FROM Invoice
ORDER BY Ranking;


-- ============================================================
-- PARTE 03 - SUM() OVER() E FATURAMENTO ACUMULADO
-- ============================================================

-- EXERCICIO 03
-- Enunciado:
-- Utilize a função SUM() OVER() para calcular o
-- faturamento acumulado de cada cliente ao longo
-- das datas das faturas.
--
-- Apresente as seguintes informações:
-- InvoiceId, CustomerId, InvoiceDate, Total
-- e Faturamento_Acumulado.
--
-- O cálculo deve reiniciar para cada cliente e
-- considerar a sequência cronológica das faturas.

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


-- ============================================================
-- PARTE 04 - AVG() OVER() E MÉDIA POR CLIENTE
-- ============================================================

-- EXERCICIO 04
-- Enunciado:
-- Utilize a função AVG() OVER() para calcular a média
-- dos valores das faturas de cada cliente.
--
-- Apresente as seguintes informações:
-- InvoiceId, CustomerId, Total e Media_Faturas.
--
-- O resultado deve manter todas as faturas,
-- apresentando a média correspondente ao cliente
-- em cada registro.

SELECT
    InvoiceId,
    CustomerId,
    Total,
    AVG(Total) OVER (
        PARTITION BY CustomerId
    ) AS Media_Faturas
FROM Invoice
ORDER BY CustomerId, InvoiceId;


-- ============================================================
-- RESUMO DOS CONTEUDOS ESTUDADOS
-- ============================================================

-- ROW_NUMBER():
-- Numera as linhas dentro de cada partição, sem repetir
-- a numeração, mesmo quando existem valores iguais.

-- RANK():
-- Cria rankings e atribui a mesma posição para valores
-- empatados, podendo deixar lacunas na sequência.

-- SUM() OVER():
-- Permite realizar cálculos acumulados ou totais por
-- grupos sem reduzir a quantidade de registros.

-- AVG() OVER():
-- Calcula médias por grupo mantendo os registros
-- individuais no resultado.

-- PARTITION BY:
-- Divide os registros em grupos para os cálculos
-- das funções de janela.

-- ORDER BY:
-- Define a sequência utilizada nos cálculos da janela.


-- ============================================================
-- FIM DA AULA 07
-- ============================================================
