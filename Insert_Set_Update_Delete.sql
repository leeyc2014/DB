USE madangdb;

INSERT INTO book
(`bookid`,
`bookname`,
`publisher`,
`price`)
VALUES
(12, 'a', 'b', 'c');

UPDATE book
SET
`bookname` = '미국 축구란?',
`publisher` = '부산대',
`price` = 4900
WHERE `bookid` = 11;

UPDATE book
SET
`bookid` = 13;
-- WHERE `bookid` = 7;

DELETE FROM book
WHERE bookid = 11;
