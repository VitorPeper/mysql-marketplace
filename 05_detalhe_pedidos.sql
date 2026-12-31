USE marketplace_portfolio;

SELECT
    o.order_id AS numero_pedido,
    c.full_name AS cliente,
    o.order_date AS data_pedido,
    o.status AS situacao,
    SUM(oi.quantity * oi.unit_price) AS valor_pedido
FROM sales_orders AS o
JOIN customers AS c
    ON o.customer_id = c.customer_id
JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY
    o.order_id,
    c.full_name,
    o.order_date,
    o.status
ORDER BY o.order_id;