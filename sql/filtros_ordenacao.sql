
-- Exercício 01
-- Enunciado: A equipe comercial da NovaDrive precisa
-- identificar os veículos disponíveis no catálogo
-- com valores entre R$ 280.000 e R$ 400.000,
-- incluindo os dois limites.
-- Retorne o identificador, o nome, o tipo e o valor
-- desses veículos.

select id_veiculos, nome, tipo, valor
from public.veiculos
where valor >= 280000 and valor <= 400000;

select id_veiculos, nome, tipo, valor
from public.veiculos
where valor between 280000 and 400000;

-- Exercício 02
-- Enunciado: A equipe comercial da NovaDrive deseja
-- realizar uma campanha direcionada aos veículos
-- do tipo Sedã ou SUV Compacta.
-- Retorne o identificador, o nome, o tipo e o valor
-- dos veículos pertencentes a essas categorias.

select id_veiculos, nome, tipo, valor
from public.veiculos
where tipo = 'Sedã'
    or tipo = 'SUV Compacta';


-- Exercício 03
-- Enunciado: A NovaDrive está preparando uma campanha
-- comercial para três categorias de veículos:
-- Sedã, SUV Compacta e Superesportivo.
-- Retorne o nome, o tipo e o valor dos veículos
-- pertencentes a essas categorias.

select nome, tipo, valor
from public.veiculos
where tipo in('Sedã', 'SUV Compacta', 'Superesportivo');

-- Exercício 04
-- Enunciado: A equipe comercial da NovaDrive precisa
-- conhecer todas as categorias de veículos existentes
-- no catálogo da empresa.
-- Retorne somente as categorias, sem repetições.

select distinct (tipo)
from public.veiculos;

-- Exercício 05
-- Enunciado: A equipe de engenharia de dados da NovaDrive
-- precisa conhecer a estrutura da tabela de vendas
-- antes de desenvolver um processo de extração de dados.
-- Retorne todos os atributos da tabela, limitando
-- o resultado a 10 registros.

select * from public.vendas
limit 10;

-- Exercício 06
-- Enunciado: A diretoria comercial da NovaDrive deseja
-- conhecer as 10 vendas de maior valor realizadas
-- pela empresa.
-- Retorne o identificador da venda, o identificador
-- do veículo, o valor pago e a data da venda.
-- Apresente os resultados do maior para o menor valor pago.

select id_vendas, id_veiculos, valor_pago, data_venda
from public.vendas
ORDER BY valor_pago desc
limit 10;