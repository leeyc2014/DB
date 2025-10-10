use madangdb;

select round(14.445, -1);
select ceil(14.445);
select floor(14.445);

select upper(concat('hello',' ','world'));
select rpad('hello', 10, '-');
select replace('hello', 'l', 'r');
select substr('helloworld', 4, 5);
select length('helloworld');
select char_length('안녕하세요');
select trim(' Helloworld ');

select str_to_date('2025-10-02', '%Y-%m-%d');
select date_format('2025-10-02', '20%y-%m-%d');
select adddate('2025-10-02', 10);
select adddate(curdate(), 10);

select datediff(curdate(), orderdate)
from orders;

select sum(price)/count(price), count(price), min(price), max(price), avg(price)
from book;