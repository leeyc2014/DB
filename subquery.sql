use madangdb;

select sum(saleprice)
from orders
where custid = (select custid from customer where name = '박지성');

-- 중첩질의
select orderid, saleprice
from orders
where saleprice <= (select avg(saleprice) from orders);

select orderid, custid, saleprice
from orders od1
where saleprice > (select avg(saleprice) from orders od2 where od1.custid=od2.custid);

select sum(saleprice) 'total'
from orders
where custid in (select custid from customer where address like '%대한민국%');

select orderid, saleprice
from orders
where saleprice > all(select saleprice from orders where custid='3');

select sum(saleprice) 'total'
from orders od
where exists (select * from customer cs where address like '%대한민국%' and cs.custid=od.custid);

-- 스칼라 부속질의
select (select name from customer cs where cs.custid=od.custid) 'name', sum(saleprice) 'total'
from orders od
group by od.custid;

alter table orders add bname varchar(40);

update orders
set bname = (select bookname from book where book.bookid=orders.bookid);

-- 인라인 뷰
select cs.name, sum(od.saleprice) 'total'
from (select custid, name from customer where custid <= 2) cs, orders od
where cs.custid=od.custid
group by cs.name;

