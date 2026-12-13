
/*
===============================================================================
SQL LEARNING JOURNEY
AULA 03 - FUNCOES DE AGREGACAO E AGRUPAMENTO
PARTE 02 - GROUP BY E HAVING
===============================================================================

Banco de dados: Chinook
SGBD: MySQL
Ferramenta: MySQL Workbench

OBJETIVO:
Desenvolver consultas SQL utilizando agrupamento de registros,
funcoes de agregacao e filtros aplicados aos grupos.

CONTEUDOS ABORDADOS:
- GROUP BY  : Agrupamento de registros.
- HAVING    : Filtragem de grupos.
- WHERE     : Filtragem de registros individuais.
- COUNT()   : Contagem de registros.
- SUM()     : Soma de valores.
- AVG()     : Calculo de media.

===============================================================================
*/


/*
===============================================================================
EXERCICIO 01 - FATURAMENTO POR CLIENTE
===============================================================================

ENUNCIADO:
Na tabela Invoice, apresente o CustomerId e o faturamento total
de cada cliente.

Utilize SUM() e GROUP BY.

CONCEITOS:
SUM() calcula a soma dos valores.
GROUP BY agrupa os registros por cliente.

RESOLUCAO:
*/

SELECT
    CustomerId,
    SUM(Total) AS Faturamento_Total
FROM Invoice
GROUP BY CustomerId;


/*
===============================================================================
EXERCICIO 02 - QUANTIDADE DE FATURAS POR CLIENTE
===============================================================================

ENUNCIADO:
Apresente o CustomerId e a quantidade de faturas de cada cliente.

Utilize COUNT() e GROUP BY.

CONCEITOS:
COUNT(*) contabiliza os registros.
GROUP BY realiza o agrupamento por cliente.

RESOLUCAO:
*/

SELECT
    CustomerId,
    COUNT(*) AS Quantidade_Faturas
FROM Invoice
GROUP BY CustomerId;


/*
===============================================================================
EXERCICIO 03 - TICKET MEDIO POR CLIENTE
===============================================================================

ENUNCIADO:
Apresente o CustomerId e o valor medio das faturas de cada cliente.

Utilize AVG() e GROUP BY.

CONCEITOS:
AVG() calcula a media dos valores.
GROUP BY agrupa as faturas por cliente.

RESOLUCAO:
*/

SELECT
    CustomerId,
    AVG(Total) AS Ticket_Medio
FROM Invoice
GROUP BY CustomerId;


/*
===============================================================================
EXERCICIO 04 - CLIENTES COM FATURAMENTO SUPERIOR A 40
===============================================================================

ENUNCIADO:
Identifique os clientes cujo faturamento total seja superior a 40.

Utilize SUM(), GROUP BY e HAVING.

CONCEITOS:
SUM() calcula o faturamento de cada cliente.
GROUP BY agrupa as faturas por cliente.
HAVING filtra os grupos com faturamento superior a 40.

RESOLUCAO:
*/

SELECT
    CustomerId,
    SUM(Total) AS Faturamento_Total
FROM Invoice
GROUP BY CustomerId
HAVING SUM(Total) > 40;


/*
===============================================================================
EXERCICIO 05 - ANALISE CONSOLIDADA POR CLIENTE
===============================================================================

ENUNCIADO:
Apresente as seguintes informacoes para cada cliente:

1. CustomerId.
2. Quantidade de faturas.
3. Faturamento total.
4. Ticket medio.

REGRAS:
- Considerar somente faturas com valor superior a 5.
- Apresentar apenas clientes cujo faturamento total seja superior a 40.

Utilize WHERE, GROUP BY e HAVING.

CONCEITOS:
WHERE filtra os registros antes do agrupamento.
GROUP BY agrupa as faturas por cliente.
COUNT() contabiliza as faturas.
SUM() calcula o faturamento total.
AVG() calcula o ticket medio.
HAVING filtra os grupos apos a agregacao.

RESOLUCAO:
*/

SELECT
    CustomerId,
    COUNT(*) AS Quantidade_Faturas,
    SUM(Total) AS Faturamento_Total,
    AVG(Total) AS Ticket_Medio
FROM Invoice
WHERE Total > 5
GROUP BY CustomerId
HAVING SUM(Total) > 40;


/*
===============================================================================
RESUMO DA AULA 03 - PARTE 02
===============================================================================

CONCEITOS ESTUDADOS:

1. GROUP BY
   Agrupa registros que possuem valores iguais em uma ou mais colunas.

2. HAVING
   Filtra os resultados agrupados com base em condicoes definidas.

3. WHERE
   Filtra registros individuais antes do agrupamento.

4. COMBINACAO DE COMANDOS
   Utilizacao conjunta de WHERE, GROUP BY e HAVING.

RESULTADO DOS EXERCICIOS:

Total de exercicios: 5
Exercicios corretos: 5
Exercicios incorretos: 0
Aproveitamento: 100%

APLICACOES NO CONTEXTO PROFISSIONAL:

- Analise de faturamento por cliente.
- Identificacao de clientes com maior volume financeiro.
- Contagem de pedidos e transacoes.
- Calculo de ticket medio por categoria.
- Consolidacao de indicadores gerenciais.
- Analises de desempenho para projetos de BI.

===============================================================================
ENCERRAMENTO DA AULA 03
===============================================================================

CONTEUDOS CONSOLIDADOS:

PARTE 01:
- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()

PARTE 02:
- GROUP BY
- HAVING
- WHERE aplicado ao agrupamento

DESEMPENHO GERAL DA AULA 03:

Total de exercicios: 10
Exercicios corretos: 10
Aproveitamento: 100%

PROXIMA AULA:
AULA 04 - RELACIONAMENTO ENTRE TABELAS E JOIN

Conteudos previstos:
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- ON
- Chaves primarias e estrangeiras.

===============================================================================
FIM DO ARQUIVO - AULA 03 / PARTE 02
===============================================================================
