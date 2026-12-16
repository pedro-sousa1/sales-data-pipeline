-- Exercício 01
-- Enunciado: A equipe comercial da NovaDrive precisa conhecer
-- todos os dados disponíveis na tabela de veículos cadastrados.

SELECT *
FROM public.veiculos;


-- Exercício 02
-- Enunciado: Para realizar uma exploração inicial dos dados,
-- retorne todas as colunas e, no máximo, 10 registros
-- da tabela de veículos.

SELECT *
FROM public.veiculos
LIMIT 10;

-- Exercício 03
-- Enunciado: A equipe comercial da NovaDrive precisa gerar
-- uma listagem dos veículos disponíveis no catálogo.
-- Retorne apenas o identificador, o nome e o valor
-- de cada veículo, sem utilizar o asterisco (*).

SELECT id_veiculos, nome, valor
FROM public.veiculos;

-- Exercício 04
-- Enunciado: A equipe comercial da NovaDrive está preparando
-- uma campanha para veículos de alto valor.
-- Para isso, precisa de uma listagem contendo o identificador,
-- o nome e o valor dos veículos que custam mais de R$ 300.000.

SELECT id_veiculos, nome, valor
FROM public.veiculos
WHERE valor > 300000;

-- Exercício 05
-- Enunciado: Um cliente chegou a uma concessionária
-- da NovaDrive com um orçamento máximo de R$ 300.000.
-- A equipe comercial precisa apresentar os veículos
-- que o cliente consegue comprar dentro desse orçamento.
-- Retorne o nome, o tipo e o valor desses veículos 

SELECT nome, tipo, valor
FROM public.veiculos
WHERE valor <= 300000;

-- Exercício 06
-- Enunciado: A NovaDrive está preparando uma campanha
-- comercial para veículos com valores entre R$ 300.000
-- e R$ 500.000, incluindo os dois valores.
-- A equipe precisa de uma listagem contendo o nome,
-- o tipo e o valor dos veículos que atendem a esse critério.

SELECT nome, tipo, valor
FROM public.veiculos
WHERE valor >= 300000 
and valor <= 500000;

-- Exercício 07
-- Enunciado: A equipe comercial da NovaDrive precisa
-- identificar os veículos com valores entre R$ 250.000
-- e R$ 350.000, incluindo os limites.
-- Retorne o identificador, o nome, o tipo e o valor
-- dos veículos que atendem a esse intervalo.

select id_veiculos, nome, tipo, valor 
from public.veiculos
 where valor between 250000 and 350000;  