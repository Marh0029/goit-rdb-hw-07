-- 1. Витяг року, місяця і дня з date
SELECT 
    id,
    date,
    EXTRACT(YEAR FROM date) AS year,
    EXTRACT(MONTH FROM date) AS month,
    EXTRACT(DAY FROM date) AS day
FROM orders;

-- 2. Додавання одного дня до date
SELECT 
    id,
    date,
    DATE_ADD(date, INTERVAL 1 DAY) AS next_day
FROM orders;

-- 3. Перетворення date у timestamp
SELECT 
    id,
    date,
    UNIX_TIMESTAMP(date) AS timestamp_seconds
FROM orders;

-- 4. Кількість рядків у заданому діапазоні дат
SELECT 
    COUNT(*) AS total_orders
FROM orders
WHERE date BETWEEN '1996-07-10 00:00:00' AND '1996-10-08 00:00:00';

-- 5. Створення JSON-об'єкта
SELECT 
    id,
    date,
    JSON_OBJECT('id', id, 'date', date) AS order_json
FROM orders;