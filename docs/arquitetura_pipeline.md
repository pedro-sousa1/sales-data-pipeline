# Arquitetura do Pipeline de Vendas

## Objetivo

Construir um pipeline de dados para ingestão, transformação,
validação e disponibilização de dados de vendas.

## Fontes de dados

- Arquivos CSV.
- Banco de dados PostgreSQL.

## Camadas de processamento

- Raw: armazenamento dos dados brutos.
- Trusted: limpeza, padronização e validação dos dados.
- Refined: dados consolidados para consumo analítico.

## Tecnologias previstas

- PostgreSQL
- SQL
- Python
- PySpark
- Apache Airflow
- Git e GitHub
- Jenkins

## Qualidade dos dados

- Validação de registros duplicados.
- Verificação de valores nulos.
- Validação dos tipos de dados.
- Validação das regras de negócio.

## Ambiente de desenvolvimento

O projeto será desenvolvido em ambiente local,
utilizando dados fictícios.

## Resultado esperado

Disponibilizar dados confiáveis e organizados
para análise de indicadores de vendas.