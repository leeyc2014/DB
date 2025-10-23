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
set @r = 0;
call do_repeat(10, @r);
select @r as p1;

CALL `madangdb`.`InsertBook`(13, '스포츠과학', '마당과학서적', 25000);

CALL `madangdb`.`BookInsertOrUpdate`(14, '스포츠과학', '마당과학서적', 25000);

CALL `madangdb`.`Averageprice`(@myValue);
select @myValue;

-- trigger
set global log_bin_trust_function_creators=on;

use madangdb;
insert into book values(15, '스포츠 과학 1', '이상미디어', 25000);
select * from book where bookid=15;
select * from book_log where bookid=18;	-- 결과 확인

insert into book(bookid, bookname, publisher, price)
values(18,'K-Digital의 정석2','부산대학교',10000);

update book
set price = 7000
where bookid = 17;

-- functions
select do_repeat2(1000);

select *
from book
where bookid=do_repeat2(7);