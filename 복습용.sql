use madangdb;

select price, bookname
from book;

select *
from book;

select *
from book
where price < 20000;

select *
from book
where price between 10000 and 20000;

select *
from book
where price >= 10000 and price <= 20000;

select *
from book
where publisher in ('굿스포츠', '대한미디어');

select *
from book
where publisher not in ('굿스포츠', '대한미디어');

select bookname, publisher
from book
where bookname like '축구의 역사';

select bookname, publisher
from book
where bookname like '%축구%';

select *
from book
where bookname like '_구%';

select *
from book
where bookname like '%축구%' and price >= 20000;

select *
from book
where publisher ='굿스포츠' or publisher = '대한미디어';

select *
from book
order by bookname;

select *
from book
order by price, bookname;

select *
from book
order by price desc, publisher asc;

select sum(saleprice) as 총매출
from orders;

select sum(saleprice) as 총매출
from orders
where custid=2;

select sum(saleprice) as total,
	   avg(saleprice) as average,
       min(saleprice) as minimum,
       max(saleprice) as maximum
from orders;

select custid, count(*) as 도서수량,
	   sum(saleprice) as 총액
from orders
group by custid;

select custid, count(*) as 도서수량
from orders
where saleprice >= 8000
group by custid
having count(*) >= 2;

select *
from customer, orders
where customer.custid=orders.custid;

select *
from customer, orders
where customer.custid=orders.custid
order by customer.custid;       

select name, saleprice
from customer, orders
where customer.custid=orders.custid;

select name, sum(saleprice)
from customer, orders
where customer.custid=orders.custid
group by customer.name
order by customer.name;

select customer.name, book.bookname
from customer, orders, book
where customer.custid=orders.custid and orders.bookid=book.bookid;

select customer.name, book.bookname
from customer, orders, book
where customer.custid=orders.custid and orders.bookid=book.bookid and book.price=20000;

select customer.name, saleprice
from customer left outer join orders on customer.custid=orders.custid;

select bookname
from book
where price=(select max(price) from book);

select name
from customer
where custid in (1, 2, 3, 4);

select name
from customer
where custid in(select custid
				from orders
				where bookid in(select bookid
								from book
                                where publisher='대한미디어'));
                                
select b1.bookname
from book b1
where b1.price > (select avg(b2.price)
				  from book b2
                  where b2.publisher=b1.publisher);
                  
select name
from customer
where address like '대한민국%'
union
select name
from customer
where custid in (select custid from orders);

select name, address
from customer cs
where exists (select *
			  from orders od
			  where cs.custid=od.custid);
              
select bookname, price
from book;

select bookid, bookname, publisher, price
from book;

select distinct publisher
from book;

select bookid, bookname, publisher, price
from book
where price < 20000;

select bookid, bookname, publisher, price
from book
where price >= 10000 and price < 20000;

select bookid, bookname, publisher, price
from book
where publisher in ('굿스포츠', '대한미디어');

select bookname, publisher
from book
where bookname like '축구의 역사';

select bookid, bookname, publisher, price
from book
where bookname like '_구%';

select bookid, bookname, publisher, price
from book
where bookname like '%축구%' and price >= 20000;

select bookid, bookname, publisher, price
from book
where publisher like '굿스포츠' or publisher = '대한미디어';

select bookid, bookname, publisher, price
from book
order by bookname;

select bookid, bookname, publisher, price
from book
order by publisher, bookname;

select bookid, bookname, publisher, price
from book
order by price desc, bookname;

select abs(-78), abs(+78);

select round(4.875, 1);

select custid '고객번호', round(sum(saleprice)/count(*), -2) '평균금액'
from orders
group by custid;

select bookid, replace(bookname, '야구', '농구') bookname, publisher, price
from book;

select bookname '제목', char_length(bookname) '문자수', length(bookname) '바이트수'
from book
where publisher = '굿스포츠';

select substr(name, 1, 1) '성', count(*) '인원'
from customer
group by substr(name, 1, 1);

select orderid '주문번호', orderdate '주문일', adddate(orderdate, interval 10 day) '확정'
from orders;

select orderid '주문번호', date_format(orderdate, '%Y-%m-%d') '주문일', custid '고객번호', bookid '도서번호'
from orders
where orderdate=str_to_date('20240707', '%Y%m%d');

select sysdate(), date_format(sysdate(), '%Y.%m/%d %a %h:%i') 'sysdate_1';

select name '이름', ifnull(phone, '연락처 없음') '전화번호'
from customer;

set @seq:=0;

select (@seq:=@seq+1) '순번', custid, name, phone
from customer
where @seq < 2;