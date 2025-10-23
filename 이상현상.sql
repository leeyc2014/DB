use ch07;

start transaction;
rollback;

select sid, class
from summer;

select price
from summer
where class like 'C';

select distinct class
from summer
where price=(select max(price) from summer);

select count(*), sum(price)
from summer;

-- 삭제이상
select price 'C수강료'
from summer
where class like 'C';

set sql_safe_updates=0;
set sql_safe_updates=1;

delete from summer
where class='C++';

select price 'C 수강료'
from summer
where class like 'C';

-- 삽입이상
insert into summer values(100, 'C++', 25000);

select *
from summer;

select count(*) '수강 인원'
from summer;

select count(sid) '수강 인원'
from summer;

select count(*) '수강 인원'
from summer
where sid is not null;

-- 수정이상
update summer
set price=15000
where class='JAVA';

select *
from summer;

select distinct price 'JAVA 수강료'
from summer
where class like 'JAVA';

update summer
set price=15000
where class like 'JAVA' and sid=100;

select *
from summer;

select price 'JAVA 수강료'
from summer
where class like 'JAVA';

-- 정규화
create table summer_class
select class, price
from summer
group by class, price;