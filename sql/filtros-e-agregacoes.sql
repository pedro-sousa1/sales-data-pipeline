-- Exercício 01
-- Enunciado: A diretoria comercial da NovaDrive deseja
-- identificar as cinco vendas de maior valor realizadas
-- pela concessionária de identificador 19.
-- Retorne o identificador da venda, o identificador
-- do veículo, o identificador da concessionária,
-- o valor pago e a data da venda.
-- Considere somente vendas com valor pago superior
-- a R$ 300.000.
-- Apresente os resultados do maior para o menor valor pago.

select id_vendas, id_veiculos, id_concessionarias, valor_pago, data_venda 
from public.vendas
where id_concessionarias = 19
    and valor_pago > 300000
ORDER BY valor_pago desc
limit 5;

-- Exercício 02
-- Enunciado: A equipe comercial da NovaDrive deseja
-- analisar as vendas realizadas pelas concessionárias
-- de identificadores 19 ou 25.
-- Independentemente da concessionária, considere
-- somente vendas com valor pago superior a R$ 400.000.
-- Retorne o identificador da venda, o identificador
-- da concessionária, o valor pago e a data da venda.
-- Apresente os resultados do maior para o menor
-- valor pago, limitando a consulta a 10 registros.

select id_vendas, id_concessionarias, valor_pago, data_venda
from public.vendas
 where (id_concessionarias = 19  or id_concessionarias = 25)
  and valor_pago > 400000
order by valor_pago desc 
limit 10;

-- Exercício 03
-- Enunciado: A equipe de engenharia de dados da NovaDrive
-- precisa identificar vendas que não possuem o valor pago
-- informado no banco de dados.
-- Utilize a tabela public.vendas.
-- Retorne o identificador da venda, o identificador
-- do veículo, o valor pago e a data da venda.
-- Apresente somente os registros cujo valor pago seja nulo.

select id_vendas, id_veiculos, valor_pago, data_venda
from public.vendas
where valor_pago is null;

-- Exercício 04
-- Enunciado: A equipe de engenharia de dados da NovaDrive
-- precisa selecionar registros de vendas para uma
-- futura extração de dados.
-- Utilize a tabela public.vendas.
-- Retorne o identificador da venda, o identificador
-- da concessionária, o valor pago e a data da venda.

-- Considere somente vendas:
-- 1. Das concessionárias 19 ou 25.
-- 2. Com valor pago não nulo.
-- 3. Com valor pago superior a R$ 300.000.
-- Ordene pelo valor pago, do maior para o menor,
-- e retorne somente 15 registros.

select id_vendas, id_concessionarias, valor_pago, data_venda
from public.vendas
where (id_concessionarias = 19 or id_concessionarias = 25)
    and valor_pago > 300000 
    and valor_pago is not null
order by valor_pago desc 
limit 15;

-- Exercício 05
-- Enunciado: A diretoria comercial da NovaDrive
-- precisa conhecer a quantidade total de vendas
-- realizadas pela concessionária de identificador 19.
-- Utilize a tabela public.vendas.
-- Retorne somente a quantidade de registros
-- que atendem a essa condição.

select count(*) as total_vendas 
from public.vendas
where id_concessionarias = 19;

-- Exercício 06
-- Enunciado: A diretoria financeira da NovaDrive
-- precisa conhecer o faturamento total obtido
-- pela concessionária de identificador 19.
-- Utilize a tabela public.vendas.
-- Retorne somente a soma dos valores pagos
-- nas vendas realizadas por essa concessionária.

select sum(valor_pago) as faturamento_total
from public.vendas
where id_concessionarias = 19;

-- Exercício 07
-- Enunciado: A diretoria comercial da NovaDrive
-- deseja conhecer o ticket médio das vendas
-- realizadas pela concessionária de identificador 19.
-- Utilize a tabela public.vendas.
-- Retorne somente a média dos valores pagos
-- nas vendas realizadas por essa concessionária.

select avg(valor_pago) as valor_medio_vendas 
from public.vendas
where id_concessionarias = 19;

-- Exercício 08
-- Enunciado: A equipe financeira da NovaDrive
-- precisa identificar o menor valor pago
-- entre as vendas da concessionária 25.
-- Utilize a tabela public.vendas.
-- Retorne somente o menor valor pago.

select min (valor_pago) as menor_valor_pago
from public.vendas
where id_concessionarias = 25;

-- Exercício 09
-- Enunciado: A diretoria comercial da NovaDrive
-- deseja conhecer o maior valor pago entre
-- as vendas realizadas pelas concessionárias 19 ou 25.
-- Utilize a tabela public.vendas.
-- Retorne somente o maior valor pago,
-- considerando as duas concessionárias.

select max(valor_pago) as maior_valor_pago
from public.vendas
where id_concessionarias in (19, 25);