use madangdb;

-- 1-1 
select bookname
from book
where bookid=1;

-- 1-2
select bookname, price
from book
where price >= 20000;

-- 1-3
select customer.name, ifnull(sum(orders.saleprice), 0)
from customer, orders
where customer.custid = orders.custid and customer.name='박지성';

-- 1-4
select customer.name, ifnull(count(*), 0) as count
from customer, orders
where customer.custid = orders.custid and customer.name='박지성';

-- 2-1
select ifnull(count(*), 0) as count
from book;

-- 2-2
select ifnull(count(distinct publisher), 0) as count
from book;

-- 2-3
select name, address
from customer;

-- 2-4
select orderid, orderdate
from orders
where orderdate between '2024-07-04' and '2024-07-07';

-- 2-5
select orderid, orderdate
from orders
where not orderdate between '2024-07-04' and '2024-07-07'; 

-- 2-6
select name, address
from customer
where name like '김%';

-- 2-7
select name, address
from customer
where name like '김%' and name like '%아';



-- 1-5
select customer.name, ifnull(count(distinct book.publisher), 0) as publishercount
from customer, book, orders
where customer.custid = orders.custid and book.bookid = orders.bookid and customer.name='박지성';

-- 1-6
select customer.name, book.price, orders.saleprice, book.price - orders.saleprice as discount
from customer, book, orders
where customer.custid = orders.custid and book.bookid = orders.bookid and customer.name='박지성';

-- 1-7 
select customer.name, book.bookname
from customer, orders, book
where customer.custid = orders.custid and book.bookid = orders.bookid and not customer.name='박지성';