O sistema foi desenvolvido para resolver o problema de organização dos pedidos da lanchonete, substituindo o controle manual por um banco de dados relacional.

A estrutura foi dividida em quatro tabelas principais:

Clientes: armazena informações dos clientes
Produtos: registra os itens vendidos
Pedidos: representa cada compra realizada
Itens_pedido: relaciona os produtos aos pedidos

Essa separação evita redundância de dados e permite maior controle das informações.

O PostgreSQL foi utilizado por sua robustez e suporte a integridade relacional.

As consultas permitem visualizar pedidos, itens e calcular o total das vendas.