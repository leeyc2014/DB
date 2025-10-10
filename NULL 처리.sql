use madangdb;

SELECT ifnull(phone, '---------------')
FROM madangdb.customer;

set @seq := 0;

select (@seq := @seq + 1), bookname, price
from book;

select row_number() over (order by price), bookname, price
from book;

select *
from book
order by price desc
limit 3;

select ifnull(sum((select price from book where bookid = 12)), 0) as total;

select sum((select saleprice from orders where custid = 2))
from orders;

create table orders2
select * from orders;

select ifnull(sum(saleprice), 0) as total, 
	   round(ifnull(avg(saleprice), 0)) as avg
from orders2;
