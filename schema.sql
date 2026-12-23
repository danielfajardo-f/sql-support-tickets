create table customers (
  id         serial primary key,
  name       varchar(100) not null,
  email      varchar(100) not null unique,
  plan       varchar(50)  not null,           
  created_at timestamp    not null default now()
);
 
create table agents (
  id       serial primary key,
  name     varchar(100) not null,
  tier     smallint     not null check (tier in (1, 2)),
  hired_at date         not null
);
 
create table tickets (
  id          serial primary key,
  customer_id integer      not null references customers(id),
  agent_id    integer      references agents(id),   
  category    varchar(50)  not null,                
  priority    varchar(20)  not null,                
  status      varchar(20)  not null,                
  subject     varchar(200),
  created_at  timestamp    not null default now(),
  resolved_at timestamp                             -
);
 
create table escalations (
  id           serial primary key,
  ticket_id    integer      not null references tickets(id),
  from_tier    smallint     not null,
  to_tier      smallint     not null,
  escalated_at timestamp    not null,
  reason       varchar(200)
);

create table ticket_comments (
  id         serial primary key,
  ticket_id  integer      not null references tickets(id),
  author     varchar(100) not null,
  body       text         not null,
  created_at timestamp    not null default now()
);

insert into agents (name, tier, hired_at) values
  ('Rachel Adams',   1, '2024-03-04'),  
  ('Tom Nguyen',     1, '2024-06-17'),
  ('Priya Patel',    1, '2024-09-02'),
  ('Carlos Rivera',  1, '2025-01-13'),
  ('Hannah Lee',     1, '2025-04-07'),
  ('Marcus Johnson', 1, '2025-08-18'),
  ('Elena Petrov',   2, '2022-11-14'),
  ('David Kim',      2, '2023-02-06'),
  ('Aisha Khan',     2, '2023-07-24'),
  ('Ryan Murphy',    2, '2024-01-15');
  ('John Grayson',   1, '2024-03-04'),
   ('Kepin the day',   1, '2024-03-04'),
insert into customers (name, email, plan, created_at)
select

  now() - (random() * interval '730 days')
from (
  select
    n,
    (array['Emily','James','Olivia','Michael','Sophie','Daniel','Grace','Liam',
           'Chloe','Noah','Ava','Ethan','Mia','Lucas','Zoe','Henry'])
      [1 + floor(random() * 16)::int] as first_name,
    (array['Carter','Wilson','Bennett','Brooks','Turner','Harris','Mitchell',
           'Cooper','Reed','Foster','Hughes','Morgan','Bailey','Hayes','Price','Ward'])
      [1 + floor(random() * 16)::int] as last_name,
    (array['free','free','free','basic','basic','pro','enterprise'])
      [1 + floor(random() * 7)::int] as plan
  from generate_series(1, 200) as n
) as t;




