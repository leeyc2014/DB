INSERT INTO `madang2`.`book`
(
`bookname`,
`publisher`,
`price`)
VALUES
(
'스포츠 의학',
'한솔의학서적',
 90000);
 
INSERT INTO `madang2`.`customer`
(
`name`,
`address`,
`phone`)
VALUES
(
'박지성',
'대한민국 서울',
'010-1234-5678');

INSERT INTO `madang2`.`orders`
(
`custid`,
`bookid`,

`orderdate`)
VALUES
(
1,
1,

curdate());


use madangdb;
select *
from book, customer, orders
where book.bookid=orders.bookid and customer.custid=orders.custid;

-- view 생성
select *
from view_orders
where custid = 1;

select *
from v_orders;

-- index 생성
create index ix_book on book(bookname);
create index ix_book2 on book(publisher, price);

-- index 확인
use madangdb;
select *
from book
where publisher='대한미디어' and price >= 30000;

-- stored procedures
call `madangdb`.`do_repeat`(1000);
select @x as p1;

-- functions
select do_repeat2(1000);

select *
from book
where bookid=do_repeat2(7);
