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
    ('Кобзар',                  1840, 1, 1),
    ('Лісова пісня',             1911, 2, 2),
    ('Захар Беркут',             1883, 3, 3),
    ('Тіні забутих предків',     1911, 4, 3),
    ('Земля',                   1902, 5, 4);

INSERT INTO users (username, email) VALUES
    ('Андрій Коваленко',  'andriy.kovalenko@gmail.com'),
    ('Олена Мельник',     'olena.melnyk@ukr.net'),
    ('Софія Бондаренко',  'sofia.bondarenko@gmail.com'),
    ('Дмитро Шевчук',     'dmytro.shevchuk@ukr.net');

INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES
    (1, 1, '2026-03-10', '2026-03-24'),
    (2, 2, '2026-03-15', '2026-03-29'),
    (3, 3, '2026-04-01', NULL),
    (5, 4, '2026-04-12', '2026-04-22');
