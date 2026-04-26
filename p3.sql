USE home_work3;
SELECT
    od.id           AS order_detail_id,
    o.id            AS order_id,
    o.date          AS order_date,
    c.name          AS customer_name,
    e.first_name    AS employee_first_name,
    e.last_name     AS employee_last_name,
    sh.name         AS shipper_name,
    p.name          AS product_name,
    p.unit          AS product_unit,
    p.price         AS product_price,
    od.quantity     AS quantity,
    cat.name        AS category_name,
    su.name         AS supplier_name
FROM order_details            AS od
INNER JOIN orders     AS o   ON od.order_id    = o.id
INNER JOIN customers  AS c   ON o.customer_id  = c.id
INNER JOIN employees  AS e   ON o.employee_id  = e.employee_id
INNER JOIN shippers   AS sh  ON o.shipper_id   = sh.id
INNER JOIN products   AS p   ON od.product_id  = p.id
INNER JOIN categories AS cat ON p.category_id  = cat.id
INNER JOIN suppliers  AS su  ON p.supplier_id  = su.id;