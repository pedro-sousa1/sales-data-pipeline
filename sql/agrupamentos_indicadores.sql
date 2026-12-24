-- Exercício 01
-- Enunciado: A diretoria comercial da NovaDrive
-- precisa conhecer a quantidade de vendas
-- realizadas por cada concessionária.
--
-- Utilize a tabela public.vendas.
-- Retorne o identificador da concessionária
-- e a quantidade total de vendas de cada uma.
-- Utilize um alias descritivo para a quantidade.

select id_concessionarias,
       count(*) as quantidade_vendas
from public.vendas
group by id_concessionarias;

-- Exercício 02
-- Enunciado: A diretoria financeira da NovaDrive
-- deseja conhecer o faturamento total de cada
-- concessionária da empresa.
-- Utilize a tabela public.vendas.
-- Retorne o identificador da concessionária
-- e o faturamento total de cada uma.
-- Utilize um alias descritivo para o faturamento.
-- Ordene os resultados do maior para o menor
-- faturamento.

select id_concessionarias,
        sum(valor_pago) as faturamento_concessionaria_total
from public.vendas
group by id_concessionarias
order by faturamento_concessionaria_total desc;

-- Exercício 03
-- Enunciado: A diretoria comercial da NovaDrive
-- precisa avaliar o desempenho de cada vendedor.
--
-- Utilize a tabela public.vendas.
-- Retorne:
-- 1. O identificador do vendedor.
-- 2. A quantidade total de vendas.
-- 3. O faturamento total.
-- 4. O ticket médio das vendas.
--
-- Utilize aliases descritivos para os indicadores.
-- Ordene pelo maior faturamento.

select id_vendedores,
       count(*) as qtd_total_vendas,
       sum(valor_pago) as faturamento_total,
       avg(valor_pago) as ticket_medio_vendas
from public.vendas
group by id_vendedores 
order by faturamento_total desc;



select a.id_vendedores,
       c.nome,
       count(*) as qtd_total_vendas,
       sum(a.valor_pago) as faturamento_total,
       avg(a.valor_pago) as ticket_medio_vendas
from public.vendas a 
left join public.vendedores c
    on a.id_vendedores = c.id_vendedores
group by a.id_vendedores, c.nome
order by faturamento_total desc;

-- Exercício 04
-- Enunciado: A diretoria comercial da NovaDrive
-- deseja identificar as concessionárias que
-- realizaram mais de 50 vendas.
--
-- Utilize a tabela public.vendas.
-- Retorne:
-- 1. O identificador da concessionária.
-- 2. A quantidade total de vendas de cada concessionária.
-- Apresente somente as concessionárias cuja
-- quantidade total de vendas seja superior a 50.
-- Utilize um alias descritivo para a quantidade.
-- Ordene os resultados da maior para a menor
-- quantidade de vendas.

select id_concessionarias,
    count(*) as qtd_vendas
from public.vendas
group by id_concessionarias
having count(*) > 50 
order by qtd_vendas desc;


-- Exercício 05
-- Enunciado: A diretoria financeira da NovaDrive
-- deseja identificar as concessionárias que
-- possuem faturamento total igual ou superior
-- a R$ 20.000.000.
-- Utilize a tabela public.vendas.
-- Retorne:
-- 1. O identificador da concessionária.
-- 2. A quantidade total de vendas.
-- 3. O faturamento total de cada concessionária.
-- Considere todas as vendas de cada concessionária
-- para calcular os indicadores.
-- Apresente somente as concessionárias que
-- atingiram o faturamento mínimo estabelecido.
-- Utilize aliases descritivos para os indicadores.
-- Ordene os resultados do maior para o menor
-- faturamento total.

select id_concessionarias, 
        count(*) as qtd_vendas,
        sum(valor_pago ) as faturamento_total
from public.vendas 
group by id_concessionarias
having sum(valor_pago) >= 20000000
order by faturamento_total desc;

-- Exercício 06
-- Enunciado: A diretoria comercial da NovaDrive
-- deseja avaliar o desempenho das concessionárias
-- nas vendas de veículos de alto valor.
-- Utilize a tabela public.vendas.
-- Considere somente vendas individuais cujo
-- valor pago seja superior a R$ 300.000.
-- Retorne:
-- 1. O identificador da concessionária.
-- 2. A quantidade de vendas consideradas.
-- 3. O faturamento total dessas vendas.
-- 4. O ticket médio dessas vendas.
-- Apresente somente as concessionárias que
-- realizaram pelo menos 20 vendas acima
-- de R$ 300.000.
-- Utilize aliases descritivos para os indicadores.
-- Ordene os resultados do maior para o menor
-- faturamento total.

select id_concessionarias,
        count(*) as qtd_vendas,
        sum(valor_pago) as faturamento_total,
        avg(valor_pago) as ticket_medio
from public.vendas
where valor_pago > 300000
group by id_concessionarias
having count(*) >= 20
order by faturamento_total desc;