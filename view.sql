--pt1

CREATE OR REPLACE VIEW vw_detalhes_vendas AS
SELECT 
    p.nome_produto,
    iv.quantidade AS quantidade_vendida,
    (iv.quantidade * iv.preco_unitario) AS valor_total_venda,
    v.id_venda,
    v.data_venda
FROM 
    vendas v
    INNER JOIN itens_venda iv ON v.id_venda = iv.id_venda
    INNER JOIN produtos p ON iv.id_produto = p.id_produto
ORDER BY 
    v.data_venda DESC;

--pt2

CREATE OR REPLACE VIEW vw_cidade_maior_vendas_2023 AS
SELECT 
    c.nome_cidade AS cidade,
    COUNT(v.id_venda) AS quantidade_total_vendas,
    SUM(iv.quantidade * iv.preco_unitario) AS valor_total_vendas
FROM 
    vendas v
    INNER JOIN clientes cl ON v.id_cliente = cl.id_cliente
    INNER JOIN cidades c ON cl.id_cidade = c.id_cidade
    INNER JOIN itens_venda iv ON v.id_venda = iv.id_venda
WHERE 
    YEAR(v.data_venda) = 2023
GROUP BY 
    c.id_cidade, c.nome_cidade
ORDER BY 
    quantidade_total_vendas DESC
LIMIT 1;
