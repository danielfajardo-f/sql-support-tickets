create table customers (  id serial primary key, name varchar(100), email varchar(100), plan varchar(50), created_at timestamp default now());

