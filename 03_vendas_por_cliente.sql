USE marketplace_portfolio;

SELECT
    c.customer_id AS id_cliente,
    c.full_name AS cliente,
    COUNT(DISTINCT o.order_id) AS quantidade_pedidos,
    SUM(oi.quantity) AS unidades_compradas,
    SUM(oi.quantity * oi.unit_price) AS valor_total_comprado
FROM customers AS c
JOIN sales_orders AS o
    ON c.customer_id = o.customer_id
JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.status IN ('PAID', 'SHIPPED', 'DELIVERED')
GROUP BY c.customer_id, c.full_name
ORDER BY valor_total_comprado DESC;