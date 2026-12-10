-- 1. Tables creation and data insertion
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



-- a)
WITH book_sales AS (
    SELECT
        b.book_id,
        b.title,
        b.genre,
        SUM(s.qty) AS units,
        SUM(s.qty * b.price) AS revenue
    FROM books b
    JOIN sales s
        ON b.book_id = s.book_id
    GROUP BY
        b.book_id,
        b.title,
        b.genre
),
stats AS (
    SELECT
        AVG(revenue) AS avg_revenue,
        SUM(revenue) AS total_revenue
    FROM book_sales
)
SELECT
    bs.title,
    bs.genre,
    bs.units,
    bs.revenue,
    ROUND((bs.revenue * 100.0) / st.total_revenue, 2) AS pct
FROM book_sales bs
CROSS JOIN stats st
WHERE bs.revenue > st.avg_revenue
ORDER BY bs.revenue DESC, bs.title ASC;

/*
-- PART (b) OUTPUT & BENCHMARK:
-- Compared Average Revenue (avg_revenue): 1420.0
-- Total Revenue across 5 sold books (total_revenue): 7100
--   (Data Stories: 1800, Python Basics: 1800, Space Facts: 1500,
--    Mystery Lane: 1400, Gita Wisdom: 600; Cook Smart has 0 sales)
--
-- Output Table:
-- title          | genre   | units | revenue | pct
-- ---------------+---------+-------+---------+-------
-- Data Stories   | Tech    | 3     | 1800    | 25.35
-- Python Basics  | Tech    | 4     | 1800    | 25.35
-- Space Facts    | Science | 3     | 1500    | 21.13
*/

-- c)
SELECT
    COUNT(*) - COUNT(payment) AS missing_payments
FROM sales;

-- ----------------------------------------------------------------------------
-- PART (c): Count of Sales with Missing Payment
--   COUNT(*) counts all rows in `sales` (10), while COUNT(payment) counts
--   only non-NULL `payment` values (8). Subtracting gives NULL/missing count (2).