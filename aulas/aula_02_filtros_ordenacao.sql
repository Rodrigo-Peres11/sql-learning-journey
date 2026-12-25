/*
===============================================================================
PROJETO: SQL LEARNING JOURNEY
AULA 02: FILTROS E ORDENAÇÃO DE DADOS
===============================================================================

Banco de dados : Chinook
SGBD           : MySQL
Ferramenta     : MySQL Workbench

OBJETIVO
Aplicar condições para selecionar registros específicos e ordenar os
resultados de acordo com critérios definidos.

CONCEITOS
- WHERE: filtra registros.
- AND: combina condições que devem ser verdadeiras.
- IN: verifica se um valor pertence a uma lista.
- BETWEEN: filtra valores dentro de um intervalo.
- LIKE: pesquisa padrões em textos.
- ORDER BY: ordena os resultados.
- ASC / DESC: define a ordenação crescente ou decrescente.

===============================================================================
*/


/*
-------------------------------------------------------------------------------
EXERCÍCIO 01 — CLIENTES CADASTRADOS NO BRASIL
-------------------------------------------------------------------------------

ENUNCIADO
Na tabela Customer, exibir todos os clientes cadastrados no Brasil.

APLICAÇÃO
Filtrar uma base de clientes por país.

RESOLUÇÃO
*/

SELECT *
FROM Customer
WHERE Country = 'Brazil';


/*
-------------------------------------------------------------------------------
EXERCÍCIO 02 — CLIENTES DE SÃO PAULO
-------------------------------------------------------------------------------

ENUNCIADO
Na tabela Customer, exibir nome, sobrenome e país dos clientes que moram
no Brasil, especificamente na cidade de São Paulo.

APLICAÇÃO
Combinar condições para segmentar registros por país e cidade.

RESOLUÇÃO
*/

SELECT
    FirstName AS Nome,
    LastName AS Sobrenome,
    Country AS Pais
FROM Customer
WHERE Country = 'Brazil'
  AND City = 'São Paulo';


/*
-------------------------------------------------------------------------------
EXERCÍCIO 03 — CLIENTES DE PAÍSES ESPECÍFICOS
-------------------------------------------------------------------------------

ENUNCIADO
Exibir todos os clientes que moram no Brasil, Canadá ou Alemanha.

APLICAÇÃO
Selecionar registros que correspondam a um conjunto de valores.

RESOLUÇÃO
*/

SELECT *
FROM Customer
WHERE Country IN ('Brazil', 'Canada', 'Germany');


/*
-------------------------------------------------------------------------------
EXERCÍCIO 04 — FATURAS EM UM INTERVALO DE VALORES
-------------------------------------------------------------------------------

ENUNCIADO
Na tabela Invoice, exibir as faturas cujo valor total esteja entre 10 e 20.

APLICAÇÃO
Filtrar transações por faixa de valor.

RESOLUÇÃO
*/

SELECT *
FROM Invoice
WHERE Total BETWEEN 10 AND 20;


/*
-------------------------------------------------------------------------------
EXERCÍCIO 05 — CLIENTES CUJO NOME COMEÇA COM A LETRA M
-------------------------------------------------------------------------------

ENUNCIADO
Exibir o primeiro nome dos clientes cujo nome começa com a letra M.

APLICAÇÃO
Pesquisar registros textuais por meio de um padrão.

RESOLUÇÃO
*/

SELECT
    FirstName AS Nome
FROM Customer
WHERE FirstName LIKE 'M%';


/*
-------------------------------------------------------------------------------
EXERCÍCIO 06 — CLIENTES DO BRASIL OU DA ARGENTINA
-------------------------------------------------------------------------------

ENUNCIADO
Exibir todos os clientes que moram no Brasil ou na Argentina.

APLICAÇÃO
Utilizar IN para simplificar a seleção de múltiplos valores de uma coluna.

RESOLUÇÃO
*/

SELECT *
FROM Customer
WHERE Country IN ('Brazil', 'Argentina');


/*
-------------------------------------------------------------------------------
EXERCÍCIO 07 — MAIORES FATURAS
-------------------------------------------------------------------------------

ENUNCIADO
Exibir InvoiceId, CustomerId e Total, ordenando as faturas do maior para
o menor valor.

APLICAÇÃO
Identificar as transações de maior valor.

RESOLUÇÃO
*/

SELECT
    InvoiceId,
    CustomerId,
    Total
FROM Invoice
ORDER BY Total DESC;


/*
-------------------------------------------------------------------------------
EXERCÍCIO 08 — FATURAS SUPERIORES A 10 ORDENADAS POR DATA
-------------------------------------------------------------------------------

ENUNCIADO
Exibir InvoiceId, CustomerId, InvoiceDate e Total das faturas com valor
superior a 10, ordenando os resultados pela data em ordem decrescente.

APLICAÇÃO
Combinar filtragem por valor e ordenação cronológica.

RESOLUÇÃO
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
RESUMO DA AULA
===============================================================================

Nesta aula foram praticados:
- Filtragem de registros com WHERE.
- Combinação de condições com AND.
- Seleção de múltiplos valores com IN.
- Filtragem por intervalo com BETWEEN.
- Pesquisa por padrões com LIKE.
- Ordenação com ORDER BY, ASC e DESC.

PRÓXIMA AULA
Funções de agregação e consolidação de indicadores.

===============================================================================
FIM DA AULA 02
===============================================================================
