# Домашнє завдання №4

### Завдання 1

Створюємо базу даних `LibraryManagement` та п'ять таблиць: `authors`, `genres`, `books`, `users`, `borrowed_books`. У `books` і `borrowed_books` додаємо зовнішні ключі.

Файл: [p1.sql](p1.sql)

```sql
CREATE SCHEMA LibraryManagement;
USE LibraryManagement;

CREATE TABLE authors (
    author_id   INT AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(100) NOT NULL
);

CREATE TABLE genres (
    genre_id   INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(100) NOT NULL
);

CREATE TABLE books (
    book_id          INT AUTO_INCREMENT PRIMARY KEY,
    title            VARCHAR(255) NOT NULL,
    publication_year YEAR,
    author_id        INT,
    genre_id         INT,
    CONSTRAINT fk_books_author FOREIGN KEY (author_id) REFERENCES authors (author_id),
    CONSTRAINT fk_books_genre  FOREIGN KEY (genre_id)  REFERENCES genres  (genre_id)
);

CREATE TABLE users (
    user_id  INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email    VARCHAR(150) NOT NULL
);

CREATE TABLE borrowed_books (
    borrow_id   INT AUTO_INCREMENT PRIMARY KEY,
    book_id     INT,
    user_id     INT,
    borrow_date DATE,
    return_date DATE,
    CONSTRAINT fk_borrowed_book FOREIGN KEY (book_id) REFERENCES books (book_id),
    CONSTRAINT fk_borrowed_user FOREIGN KEY (user_id) REFERENCES users (user_id)
);
```

<img src="p1.png" alt="Завдання 1 — схема створена" />

### Завдання 2

Наповнюємо таблиці тестовими даними з тематики української літератури — автори, жанри, книги, читачі та факти видачі книг.

Файл: [p2.sql](p2.sql)

```sql
INSERT INTO authors (author_name) VALUES
    ('Тарас Шевченко'),
    ('Леся Українка'),
    ('Іван Франко'),
    ('Михайло Коцюбинський'),
    ('Ольга Кобилянська');

INSERT INTO genres (genre_name) VALUES
    ('Поезія'),
    ('Драма'),
    ('Повість'),
    ('Роман'),
    ('Новела');

INSERT INTO books (title, publication_year, author_id, genre_id) VALUES
    ('Кобзар',               1840, 1, 1),
    ('Лісова пісня',         1911, 2, 2),
    ('Захар Беркут',         1883, 3, 3),
    ('Тіні забутих предків', 1911, 4, 3),
    ('Земля',                1902, 5, 4);

INSERT INTO users (username, email) VALUES
    ('Андрій Коваленко', 'andriy.kovalenko@gmail.com'),
    ('Олена Мельник',    'olena.melnyk@ukr.net'),
    ('Софія Бондаренко', 'sofia.bondarenko@gmail.com'),
    ('Дмитро Шевчук',    'dmytro.shevchuk@ukr.net');

INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES
    (1, 1, '2026-03-10', '2026-03-24'),
    (2, 2, '2026-03-15', '2026-03-29'),
    (3, 3, '2026-04-01', NULL),
    (5, 4, '2026-04-12', '2026-04-22');
```

### Завдання 3

Виконуємо `INNER JOIN` усіх 8 таблиць навчальної БД (з теми 3) — об'єднуємо `order_details` з `orders`, `customers`, `employees`, `shippers`, `products`, `categories` та `suppliers`.

Файл: [p3.sql](p3.sql)

```sql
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
```

<img src="p3.png" alt="Завдання 3 — INNER JOIN 8 таблиць" />

### Завдання 4.1

Підраховуємо загальну кількість рядків базового запиту з попереднього завдання за допомогою `COUNT(*)`.

Файл: [p4_1.sql](p4_1.sql)

```sql
USE home_work3;

SELECT COUNT(*) AS total_rows
FROM order_details            AS od
INNER JOIN orders     AS o   ON od.order_id    = o.id
INNER JOIN customers  AS c   ON o.customer_id  = c.id
INNER JOIN employees  AS e   ON o.employee_id  = e.employee_id
INNER JOIN shippers   AS sh  ON o.shipper_id   = sh.id
INNER JOIN products   AS p   ON od.product_id  = p.id
INNER JOIN categories AS cat ON p.category_id  = cat.id
INNER JOIN suppliers  AS su  ON p.supplier_id  = su.id;
```

<img src="p4_1.png" alt="Завдання 4.1 — COUNT" />

### Завдання 4.2

Замінюємо один з `INNER JOIN` на `RIGHT JOIN` (приєднання `customers`), щоб подивитись, як змінюється кількість рядків.

Файл: [p4_2.sql](p4_2.sql)

```sql
USE home_work3;

SELECT COUNT(*) AS total_rows
FROM order_details            AS od
INNER JOIN orders     AS o   ON od.order_id    = o.id
INNER JOIN employees  AS e   ON o.employee_id  = e.employee_id
INNER JOIN shippers   AS sh  ON o.shipper_id   = sh.id
INNER JOIN products   AS p   ON od.product_id  = p.id
INNER JOIN suppliers  AS su  ON p.supplier_id  = su.id
INNER JOIN categories AS cat ON p.category_id  = cat.id
RIGHT JOIN customers  AS c   ON o.customer_id  = c.id;
```

<img src="p4_2.png" alt="Завдання 4.2 — RIGHT JOIN" />

**Чому кількість змінюється?**
`INNER JOIN` залишає лише ті рядки, для яких є збіг в обох таблицях. `RIGHT JOIN` додатково повертає всі записи з правої таблиці навіть тоді, коли збігу зліва немає (відсутні поля заповнюються `NULL`). Тому якщо в `customers` є клієнти без замовлень, такий запит видасть більшу кількість рядків, ніж базовий `INNER JOIN`.

### Завдання 4.3

Групуємо рядки за категоріями товарів, обмежуємо вибірку за `employee_id`, фільтруємо групи через `HAVING` та сортуємо за кількістю рядків. Використовуємо `LIMIT` з `OFFSET`.

Файл: [p4_3.sql](p4_3.sql)

```sql
USE home_work3;

SELECT
    cat.name         AS category_name,
    COUNT(*)         AS rows_in_group,
    AVG(od.quantity) AS avg_quantity
FROM order_details            AS od
INNER JOIN orders     AS o   ON od.order_id    = o.id
INNER JOIN customers  AS c   ON o.customer_id  = c.id
INNER JOIN employees  AS e   ON o.employee_id  = e.employee_id
INNER JOIN shippers   AS sh  ON o.shipper_id   = sh.id
INNER JOIN products   AS p   ON od.product_id  = p.id
INNER JOIN categories AS cat ON p.category_id  = cat.id
INNER JOIN suppliers  AS su  ON p.supplier_id  = su.id
WHERE e.employee_id > 3 AND e.employee_id <= 10
GROUP BY cat.name
HAVING AVG(od.quantity) > 21
ORDER BY rows_in_group DESC
LIMIT 4 OFFSET 1;
```

<img src="p4_3.png" alt="Завдання 4.3 — GROUP BY + HAVING + LIMIT/OFFSET" />
