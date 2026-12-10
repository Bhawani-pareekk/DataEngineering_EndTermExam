-- 1. Create the books table
CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    genre VARCHAR(50),
    price INT
);

-- 2. Insert the 6 rows into books
INSERT INTO books (book_id, title, genre, price) VALUES
(1, 'Python Basics', 'Tech', 450),
(2, 'Data Stories', 'Tech', 600),
(3, 'Gita Wisdom', 'Spiritual', 300),
(4, 'Mystery Lane', 'Fiction', 350),
(5, 'Space Facts', 'Science', 500),
(6, 'Cook Smart', 'Lifestyle', 250);

-- 3. Filter genres where SUM(price) > 1000
SELECT genre, SUM(price) AS total_revenue
FROM books
GROUP BY genre
HAVING SUM(price) > 1000
ORDER BY total_revenue DESC;

-- output
-- tech 1050