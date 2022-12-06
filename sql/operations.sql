-- Операции покупки, бронирования и возврата билетов,
-- изменение планировки зала и справочников (Oracle)

-- ---------------------------------------------------------------------------
-- Зритель и кассир
-- ---------------------------------------------------------------------------

-- Покупка или бронирование билета: место помечается занятым
update sales set place_status = 1
where place_status = 0
  and places_cod_place = ...
  and seances_cod_seance = ...;

-- Возврат билета: место снова свободно
update sales set place_status = 0
where place_status = 1
  and places_cod_place = ...
  and seances_cod_seance = ...;

-- ---------------------------------------------------------------------------
-- Администратор
-- ---------------------------------------------------------------------------

-- Изменение планировки зала
delete from places where cod_place = ...;
insert into places ("row", "number", place_types_cod_type) values (..., ..., ...);

-- Изменение коэффициента на тип места
update place_types set rate_type = ... where cod_type = ...;

-- Изменение даты и времени начала сеанса
update seances
set date_seance = ..., time_start_hours = ..., time_start_minutes = ...
where cod_seance = ...;

-- Изменение коэффициента на сеанс
update seances set rate_seance = ... where cod_seance = ...;

-- Добавление и удаление фильмов
insert into movies (name_movie, companies_cod_company, genres_cod_genre, length)
values ('...', ..., ..., ...);
delete from movies where name_movie = '...';

-- Добавление и удаление прокатов
insert into rental (movies_cod_movie, rental_number, start_date, end_date, rate_movie)
values (..., ..., ..., ..., ...);
delete from rental where cod_rental = ...;

-- Добавление и удаление сеансов
insert into seances (rental_cod_rental, date_seance, time_start_hours, time_start_minutes, rate_seance)
values (..., ..., ..., ..., ...);
delete from seances where cod_seance = ...;

-- Заполнение таблицы продаж: по одной записи на каждое место сеанса
insert into sales (places_cod_place, seances_cod_seance, final_price, place_status)
values (..., ..., ..., 0);
delete from sales where seances_cod_seance = ...;
