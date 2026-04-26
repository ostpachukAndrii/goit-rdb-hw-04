use home_work3;
SELECT COUNT(*) AS total_rows
FROM order_details            AS od
INNER JOIN orders     AS o   ON od.order_id    = o.id
INNER JOIN employees  AS e   ON o.employee_id  = e.employee_id
INNER JOIN shippers   AS sh  ON o.shipper_id   = sh.id
INNER JOIN products   AS p   ON od.product_id  = p.id
INNER JOIN suppliers  AS su  ON p.supplier_id  = su.id
INNER JOIN categories AS cat ON p.category_id  = cat.id
RIGHT JOIN customers  AS c   ON o.customer_id  = c.id;