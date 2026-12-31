USE marketplace_portfolio;

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS mes,
    COUNT(DISTINCT o.order_id) AS quantidade_pedidos,
    SUM(oi.quantity * oi.unit_price) AS faturamento
FROM sales_orders AS o
JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.status IN ('PAID', 'SHIPPED', 'DELIVERED')
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY mes;