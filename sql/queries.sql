-- Запросы зрителя, кассира и администратора
-- Система продажи билетов кинотеатра (Oracle)

-- ---------------------------------------------------------------------------
-- Зритель и кассир
-- ---------------------------------------------------------------------------

-- Сеансы на сегодня со свободными местами
select distinct s.time_start_hours, s.time_start_minutes, m.name_movie
from seances s, sales sal, rental r, movies m
where sal.seances_cod_seance = s.cod_seance
  and s.rental_cod_rental = r.cod_rental
  and r.movies_cod_movie = m.cod_movie
  and s.date_seance = sysdate
  and sal.place_status = 0
order by s.time_start_hours, s.time_start_minutes;

-- Сеансы на ближайшие две недели со свободными местами
select distinct s.date_seance, s.time_start_hours, s.time_start_minutes, m.name_movie
from seances s, sales sal, rental r, movies m
where sal.seances_cod_seance = s.cod_seance
  and s.rental_cod_rental = r.cod_rental
  and r.movies_cod_movie = m.cod_movie
  and sal.place_status = 0
  and s.date_seance >= sysdate
  and s.date_seance <= trunc(sysdate) + 14
order by s.time_start_hours, s.time_start_minutes;

-- Информация о фильме
select m.name_movie, c.company, g.genre, m.length
from movies m, companies c, genres g
where m.companies_cod_company = c.cod_company
  and m.genres_cod_genre = g.cod_genre
  and m.cod_movie = 1;

-- Свободные места на конкретный сеанс
select m.name_movie, s.date_seance, s.time_start_hours, s.time_start_minutes,
       p."row", p."number"
from sales sal, places p, seances s, rental r, movies m
where sal.places_cod_place = p.cod_place
  and sal.seances_cod_seance = s.cod_seance
  and s.rental_cod_rental = r.cod_rental
  and r.movies_cod_movie = m.cod_movie
  and sal.place_status = 0
  and s.cod_seance = '1'
order by p."row";

-- Цена билета на конкретное место конкретного сеанса
select m.name_movie, s.date_seance, s.time_start_hours, s.time_start_minutes,
       p."row", p."number", sal.final_price
from sales sal, places p, seances s, rental r, movies m
where sal.places_cod_place = p.cod_place
  and sal.seances_cod_seance = s.cod_seance
  and s.rental_cod_rental = r.cod_rental
  and r.movies_cod_movie = m.cod_movie
  and sal.place_status = 0
  and s.cod_seance = '1'
  and p.cod_place = '1'
order by p."row";

-- Ближайший сеанс
select s.date_seance, s.time_start_hours, s.time_start_minutes,
       m.name_movie, cnt.cntsn
from sales sal, seances s, rental r, movies m,
     (select sal.seances_cod_seance, count(sal.final_price) cntsn
      from sales sal
      where sal.place_status = 0
      group by sal.seances_cod_seance) cnt
where s.cod_seance = cnt.seances_cod_seance
  and r.cod_rental = s.rental_cod_rental
  and m.cod_movie = r.movies_cod_movie;

-- ---------------------------------------------------------------------------
-- Администратор
-- ---------------------------------------------------------------------------

-- Количество проданных билетов за сегодня
select count(*) cnt from sales where date_sale = '12.21.2022'
union
select count(*) cnt from final_sales where date_sale = '12.13.2022';

-- Самые дорогие билеты с информацией о сеансе и месте
select s.date_seance, s.time_start_hours, s.time_start_minutes,
       m.name_movie, p."row", p."number", sal.final_price
from seances s, sales sal, rental r, movies m, places p
where sal.places_cod_place = p.cod_place
  and sal.seances_cod_seance = s.cod_seance
  and s.rental_cod_rental = r.cod_rental
  and r.movies_cod_movie = m.cod_movie
  and sal.final_price = (select max(sal.final_price) from sales)
order by s.time_start_hours, s.time_start_minutes, p."row", p."number";
