USE madangdb;

SELECT bookname, price
FROM book;
-- WHERE

SELECT bookid, bookname, publisher, price
FROM book;
-- WHERE

SELECT bookid, bookname, publisher, price
FROM book
WHERE price < 20000;

SELECT bookid, bookname, publisher, price
FROM book
-- WHERE price BETWEEN 10000 AND 20000;
-- WHERE price BETWEEN '2025-09-01' AND '2025-09-30';
WHERE price >= 10000 and price <= 20000;

SELECT bookid, bookname, publisher, price
FROM book
-- WHERE publisher = '굿스포츠' OR publisher = '대한미디어';
WHERE publisher IN ('굿스포츠', '대한미디어');
-- WHERE publisher NOT IN ('굿스포츠', '대한미디어');

SELECT bookname, publisher, price
FROM book
WHERE bookname LIKE '축구%';
-- WHERE bookname LIKE '축구의 역사';
-- WHERE bookname LIKE '_구%';

SELECT bookid, bookname, publisher, price
FROM book
ORDER BY price DESC, bookname ASC;