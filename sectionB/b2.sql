-- 1. Create books and sales tables
CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    genre VARCHAR(50),
    price INT
);

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    book_id INT,
    qty INT,
    sale_date DATE,
    city VARCHAR(50),
    payment VARCHAR(20)
);

-- 2. Insert sample rows
INSERT INTO books (book_id, title, genre, price) VALUES
(1, 'Python Basics', 'Tech', 450),
(2, 'Data Stories', 'Tech', 600),
(3, 'Gita Wisdom', 'Spiritual', 300),
(4, 'Mystery Lane', 'Fiction', 350),
(5, 'Space Facts', 'Science', 500),
(6, 'Cook Smart', 'Lifestyle', 250);

INSERT INTO sales (sale_id, book_id, qty, sale_date, city, payment) VALUES
(201, 1, 2, '2026-11-02', 'Jaipur', 'UPI'),
(202, 2, 1, '2026-11-02', 'Delhi', 'Card'),
(203, 1, 1, '2026-11-05', 'Jaipur', NULL),
(204, 4, 3, '2026-11-07', 'Mumbai', 'UPI'),
(205, 3, 2, '2026-11-08', 'Jaipur', 'Cash'),
(206, 5, 1, '2026-11-10', 'Delhi', 'UPI'),
(207, 2, 2, '2026-11-12', 'Mumbai', 'Card'),
(208, 4, 1, '2026-11-15', 'Delhi', NULL),
(209, 1, 1, '2026-11-18', 'Mumbai', 'UPI'),
(210, 5, 2, '2026-11-20', 'Jaipur', 'Card');

-- 3. Query 1: Books with no sales (LEFT JOIN + IS NULL)
SELECT b.title
FROM books AS b
LEFT JOIN sales AS s
    ON s.book_id = b.book_id
WHERE s.book_id IS NULL;

/*
OUTPUT FOR QUERY 1:
title
----------
Cook Smart

Explanation:
`book_id = 6` ('Cook Smart') does not appear in `sales`, so LEFT JOIN keeps it
with NULLs on the `sales` side, and `WHERE s.book_id IS NULL` filters only
unsold books.
*/

-- 4. Query 2: Number of sales by payment mode
SELECT COALESCE(payment, 'Unknown') AS payment_mode,
       COUNT(*) AS number_of_sales
FROM sales
GROUP BY COALESCE(payment, 'Unknown')
ORDER BY number_of_sales DESC;


/*
OUTPUT FOR QUERY 2:
payment_mode | number_of_sales
-------------+----------------
UPI          | 4
Card         | 3
Unknown      | 2
Cash         | 1

Explanation:
Total 10 rows in `sales`:
- UPI: 4 (sale_id 201, 204, 206, 209)
- Card: 3 (sale_id 202, 207, 210)
- Unknown (NULL replaced by COALESCE): 2 (sale_id 203, 208)
- Cash: 1 (sale_id 205)
*/