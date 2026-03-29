-- Projeto: Sistema de Pedidos para Lanchonete
-- Autor: Fábio Marques Melo
-- Banco: PostgreSQL
-- Descrição: Controle de pedidos, clientes e produtos



-- CRIAÇÃO DAS TABELAS

CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(15) -- Formato: (XX) XXXXX-XXXX
);

CREATE TABLE produtos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco NUMERIC(10,2) NOT NULL
);

CREATE TABLE pedidos (
    id SERIAL PRIMARY KEY,
    cliente_id INT,
    data TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'pendente',
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

CREATE TABLE itens_pedido (
    id SERIAL PRIMARY KEY,
    pedido_id INT,
    produto_id INT,
    quantidade INT,
    preco_unitario NUMERIC(10,2),
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
    FOREIGN KEY (produto_id) REFERENCES produtos(id)
);


-- INSERÇÃO DE DADOS

INSERT INTO clientes (nome, telefone)
VALUES ('João Silva', '21999999999');

INSERT INTO produtos (nome, preco)
VALUES ('X-Burger', 15.00), ('Refrigerante', 6.00);

INSERT INTO pedidos (cliente_id)
VALUES (1);

INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario)
VALUES (1, 1, 2, 15.00);


-- CONSULTAS

-- Listar pedidos
SELECT * FROM pedidos;

-- Total do pedido
SELECT 
    p.id,
    SUM(i.quantidade * i.preco_unitario) AS total
FROM pedidos p
JOIN itens_pedido i ON p.id = i.pedido_id
GROUP BY p.id;