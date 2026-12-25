
/*
===============================================================================
SQL LEARNING JOURNEY
AULA 03 - FUNCOES DE AGREGACAO
PARTE 01 - COUNT(), SUM(), AVG(), MIN() E MAX()
===============================================================================

Banco de dados: Chinook
SGBD: MySQL
Ferramenta: MySQL Workbench

OBJETIVO:
Aprender a utilizar funcoes de agregacao para gerar indicadores
consolidados a partir de uma base de dados.

CONTEUDOS ABORDADOS:
- COUNT() : Contagem de registros.
- SUM()   : Soma de valores.
- AVG()   : Calculo de media.
- MIN()   : Identificacao do menor valor.
- MAX()   : Identificacao do maior valor.

===============================================================================
*/


/*
===============================================================================
EXERCICIO 01 - CONTAGEM DE FATURAS
===============================================================================

ENUNCIADO:
Na tabela Invoice, conte quantas faturas estao registradas.

CONCEITO:
COUNT(*) contabiliza todos os registros da tabela.

RESOLUCAO:
*/

SELECT
    COUNT(*) AS Quantidade_Faturas
FROM Invoice;


/*
===============================================================================
EXERCICIO 02 - FATURAMENTO TOTAL
===============================================================================

ENUNCIADO:
Calcule o faturamento total de todas as faturas registradas
na tabela Invoice.

CONCEITO:
SUM() realiza a soma dos valores de uma coluna numerica.

RESOLUCAO:
*/

SELECT
    SUM(Total) AS Faturamento_Total
FROM Invoice;


/*
===============================================================================
EXERCICIO 03 - VALOR MEDIO DAS FATURAS
===============================================================================

ENUNCIADO:
Calcule o valor medio das faturas registradas na tabela Invoice.

CONCEITO:
AVG() calcula a media aritmetica dos valores de uma coluna.
Valores NULL sao desconsiderados no calculo.

RESOLUCAO:
*/

SELECT
    AVG(Total) AS Ticket_Medio
FROM Invoice;


/*
===============================================================================
EXERCICIO 04 - MENOR E MAIOR FATURA
===============================================================================

ENUNCIADO:
Identifique o menor e o maior valor de fatura registrado
na tabela Invoice.

CONCEITOS:
MIN() identifica o menor valor de uma coluna.
MAX() identifica o maior valor de uma coluna.

RESOLUCAO:
*/

SELECT
    MIN(Total) AS Menor_Fatura,
    MAX(Total) AS Maior_Fatura
FROM Invoice;


/*
===============================================================================
EXERCICIO 05 - CONSOLIDACAO DE INDICADORES
===============================================================================

ENUNCIADO:
Crie uma unica consulta que apresente:

1. Quantidade de faturas.
2. Faturamento total.
3. Ticket medio.
4. Menor valor de fatura.
5. Maior valor de fatura.

CONCEITO:
E possivel utilizar diferentes funcoes de agregacao
em uma mesma consulta SQL.

RESOLUCAO:
*/

SELECT
    COUNT(*) AS Quantidade_Faturas,
    SUM(Total) AS Faturamento_Total,
    AVG(Total) AS Ticket_Medio,
    MIN(Total) AS Menor_Fatura,
    MAX(Total) AS Maior_Fatura
FROM Invoice;


/*
===============================================================================
RESUMO DA AULA 03 - PARTE 01
===============================================================================

FUNCOES ESTUDADAS:

1. COUNT()
   Utilizada para contabilizar registros.

2. SUM()
   Utilizada para somar valores numericos.

3. AVG()
   Utilizada para calcular medias.

4. MIN()
   Utilizada para identificar o menor valor.

5. MAX()
   Utilizada para identificar o maior valor.

RESULTADO DOS EXERCICIOS:

Total de exercicios: 5
Exercicios corretos: 5
Exercicios incorretos: 0
Aproveitamento: 100%

APLICACOES NO CONTEXTO PROFISSIONAL:

- Calculo de faturamento e volume financeiro.
- Contagem de pedidos, compras e vendas.
- Calculo de ticket medio.
- Identificacao de maiores e menores operacoes.
- Construcao de indicadores para dashboards e relatorios gerenciais.

PROXIMA ETAPA:

AULA 03 - PARTE 02

Conteudos:
- GROUP BY: agrupamento de registros.
- HAVING: filtragem de resultados agrupados.

Objetivo:
Desenvolver analises segmentadas por cliente, pais e outras
categorias, ampliando a capacidade de extrair informacoes
estrategicas de uma base de dados.

===============================================================================
FIM DO ARQUIVO - AULA 03 / PARTE 01
===============================================================================
