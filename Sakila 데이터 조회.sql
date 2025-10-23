use sakila;
select *
from staff, store
where staff.store_id=store.store_id;

select category.category_id, category.name, film_category.film_id, film.title, film.description
from category, film_category, film
where category.category_id=film_category.category_id and film_category.film_id=film.film_id and category.name='Sports';

select r.rental_id, r.rental_date, r.return_date, f.title, p.amount, concat(c.first_name, ' ', c.last_name ) as 'customer_name', concat(s.first_name, ' ', s.last_name) as 'staff_name'
from rental r, inventory i, customer c, staff s, film f, payment p
where r.inventory_id=i.inventory_id and r.customer_id=c.customer_id and r.staff_id=s.staff_id and i.film_id=f.film_id and r.rental_id=p.rental_id
order by rental_id desc
limit 1;

select inventory_in_stock(1);

select inventory_held_by_customer(1);

set @x = 0;
CALL `sakila`.`film_in_stock`(1, 1, @x);
select @x;

select * from last_order;