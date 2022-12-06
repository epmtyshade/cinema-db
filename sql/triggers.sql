-- Триггеры журналирования изменений справочников
-- Пишут копию записи в архивную таблицу a_* при вставке

create or replace trigger insert_placetype
after insert on place_types
for each row
begin
  insert into a_placetypes (cod_type, name_type)
  values (:new.cod_type, :new.name_type);
end;
/

create or replace trigger insert_company
after insert on companies
for each row
begin
  insert into a_companies (cod_company, company)
  values (:new.cod_company, :new.company);
end;
/

create or replace trigger insert_genre
after insert on genres
for each row
begin
  insert into a_genres (cod_genre, genre)
  values (:new.cod_genre, :new.genre);
end;
/

create or replace trigger insert_movie
after insert on movies
for each row
begin
  insert into a_movies (cod_movie, name_movie)
  values (:new.cod_movie, :new.name_movie);
end;
/
