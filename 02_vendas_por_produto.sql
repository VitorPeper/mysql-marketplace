USE marketplace_portfolio;

SELECT
    p.product_name AS produto,
    SUM(oi.quantity) AS unidades_vendidas,
    SUM(oi.quantity * oi.unit_price) AS faturamento
FROM order_items AS oi
JOIN products AS p
    ON oi.product_id = p.product_id
JOIN sales_orders AS o
    ON oi.order_id = o.order_id
WHERE o.status IN ('PAID', 'SHIPPED', 'DELIVERED')
GROUP BY p.product_id, p.product_name
ORDER BY faturamento DESC;