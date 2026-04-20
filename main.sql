SELECT 
  c.customer_id, 
  c.customer_name, 
  COUNT(o.order_id) AS order_soni
FROM 
  customers c
  LEFT JOIN orders o ON c.customer_id = o.customer_id
  LEFT JOIN order_items oi ON o.order_id = oi.order_id
  LEFT JOIN products p ON oi.product_id = p.product_id
GROUP BY 
  c.customer_id, 
  c.customer_name
ORDER BY 
  order_soni DESC;

SELECT 
  c.customer_id, 
  c.customer_name, 
  AVG(o.order_total) AS oʻrtacha_order_sum
FROM 
  customers c
  LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY 
  c.customer_id, 
  c.customer_name
ORDER BY 
  oʻrtacha_order_sum DESC;

SELECT 
  c.customer_id, 
  c.customer_name, 
  COUNT(DISTINCT o.order_id) AS orderlar_soni
FROM 
  customers c
  LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY 
  c.customer_id, 
  c.customer_name
HAVING 
  COUNT(DISTINCT o.order_id) > 1
ORDER BY 
  orderlar_soni DESC;

SELECT 
  c.customer_id, 
  c.customer_name, 
  SUM(oi.quantity * p.product_price) AS umumiy_sum
FROM 
  customers c
  LEFT JOIN orders o ON c.customer_id = o.customer_id
  LEFT JOIN order_items oi ON o.order_id = oi.order_id
  LEFT JOIN products p ON oi.product_id = p.product_id
GROUP BY 
  c.customer_id, 
  c.customer_name
ORDER BY 
  umumiy_sum DESC;

SELECT 
  c.customer_id, 
  c.customer_name, 
  AVG(oi.quantity) AS oʻrtacha_mahsulot_soni
FROM 
  customers c
  LEFT JOIN orders o ON c.customer_id = o.customer_id
  LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY 
  c.customer_id, 
  c.customer_name
ORDER BY 
  oʻrtacha_mahsulot_soni DESC;

SELECT 
  c.customer_id, 
  c.customer_name, 
  SUM(CASE WHEN o.order_status = 'Shipped' THEN 1 ELSE 0 END) AS yetkazilgan_orderlar
FROM 
  customers c
  LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY 
  c.customer_id, 
  c.customer_name
ORDER BY 
  yetkazilgan_orderlar DESC;

SELECT 
  c.customer_id, 
  c.customer_name, 
  SUM(CASE WHEN o.order_status = 'On Hold' THEN 1 ELSE 0 END) AS toʻxtatilgan_orderlar
FROM 
  customers c
  LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY 
  c.customer_id, 
  c.customer_name
ORDER BY 
  toʻxtatilgan_orderlar DESC;

SELECT 
  c.customer_id, 
  c.customer_name, 
  SUM(CASE WHEN o.order_status = 'Delivered' THEN 1 ELSE 0 END) AS yetkazib_berilgan_orderlar
FROM 
  customers c
  LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY 
  c.customer_id, 
  c.customer_name
ORDER BY 
  yetkazib_berilgan_orderlar DESC;