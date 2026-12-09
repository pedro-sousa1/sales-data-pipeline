# Dicionário de Dados — Vendas

## Fonte de dados

Arquivo: `data/sample/vendas.csv`

Base de dados fictícia destinada à análise, ao processamento e à validação da qualidade dos dados de vendas.

## Estrutura dos dados

| Campo | Tipo esperado | Descrição |
|---|---|---|
| id_venda | INTEGER | Identificador único da venda |
| data_venda | DATE | Data de realização da venda |
| produto | VARCHAR | Nome do produto vendido |
| quantidade | INTEGER | Quantidade de unidades vendidas |
| valor_unitario | DECIMAL | Valor de uma unidade do produto |

## Regras de qualidade esperadas

- O identificador da venda deve ser único.
- Nenhum campo deve ser nulo.
- A quantidade deve ser maior que zero.
- O valor unitário não deve ser negativo.
- A data deve seguir o formato AAAA-MM-DD. 