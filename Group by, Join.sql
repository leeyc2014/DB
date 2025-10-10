select customer.name, ifnull(count(*), 0) as count, ifnull(sum(saleprice), 0)  '총매출'
from customer left outer join orders on orders.custid = customer.custid
group by customer.custid
order by sum(saleprice) desc;

select book.publisher, count(*), sum(saleprice)
from orders, book
where orders.bookid = book.bookid
group by book.publisher
order by sum(saleprice) desc;

select sum(saleprice) '총매출'
from orders;

select sum(saleprice) '총매출'
from orders
where custid = 2;

select sum(saleprice) as total, avg(saleprice) as average, min(saleprice) as minumum, max(saleprice) as maximum
from orders;

select count(*)
from orders;

select custid, count(*) as 도서수량, sum(saleprice) as 총액
from orders
group by custid;

select custid, count(*) as 도서수량
from orders
where saleprice >= 8000
group by custid
having count(*) >=2;

select *
from customer, orders
where customer.custid = orders.custid;

select customer.name, book.bookname
from customer, orders, book
where customer.custid=orders.custid and orders.bookid=book.bookid;

select customer.name, book.bookname
from customer, orders, book
where customer.custid=orders.custid and orders.bookid=book.bookid and book.price=20000;

