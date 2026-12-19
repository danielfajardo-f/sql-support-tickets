create table customers (
  id serial primary key,
  name varchar(100),
  email varchar(100),
  plan varchar(50),
  created_at timestamp default now()
);

create table tickets (
  id serial primary key,
  customer_id integer references customers(id),
  subject varchar(200),
  description text,
  priority varchar(20),
  status varchar(20),
  created_at timestamp default now(),
  resolved_at timestamp
);

insert into customers (name, email, plan) values
  ('Emily Carter',    'emily.carter@example.com',    'pro'),
  ('James Wilson',    'james.wilson@example.com',    'free'),
  ('Olivia Bennett',  'olivia.bennett@example.com',  'enterprise'),
  ('Michael Brooks',  'michael.brooks@example.com',  'basic'),
  ('Sophie Turner',   'sophie.turner@example.com',   'pro'),
  ('Daniel Harris',   'daniel.harris@example.com',   'basic'),
  ('Grace Mitchell',  'grace.mitchell@example.com',  'enterprise');

insert into tickets (customer_id, subject, description, priority, status, created_at, resolved_at) values
  (1, 'Cannot log in to my account',
      'I keep getting an "invalid password" error even after resetting it twice. Please help.',
      'high', 'resolved', '2026-12-01 09:00', '2026-12-01 11:30'),
  (1, 'Report export fails',
      'When I click Export to CSV, the page just spins and nothing downloads.',
      'medium', 'open', '2026-12-10 14:00', null),
  (2, 'Question about my invoice',
      'I was charged $29 but I thought I was on the free plan. Can you explain?',
      'low', 'resolved', '2026-12-03 10:00', '2026-12-04 10:00'),
  (3, 'Production service is down',
      'Our whole team cannot access the dashboard since 8 AM. This is blocking our work.',
      'high', 'resolved', '2026-12-05 08:15', '2026-12-05 09:00'),
  (3, 'Feature request: dark mode',
      'Would love a dark mode option. Our team works late and the white theme is harsh.',
      'low', 'open', '2026-12-12 16:00', null),
  (4, 'Duplicate charge on my card',
      'I see two identical charges for December. Please refund one of them.',
      'high', 'open', '2026-12-15 12:00', null),
  (5, 'Password reset email not arriving',
      'I requested a reset link three times and checked my spam folder. Nothing yet.',
      'medium', 'resolved', '2026-12-16 09:30', '2026-12-16 15:00'),
  (6, 'How do I upgrade my plan?',
      'I want to move from Basic to Pro but I cannot find the upgrade button.',
      'low', 'resolved', '2026-12-07 13:20', '2026-12-07 14:05'),
  (7, 'API returns 500 errors',
      'Since yesterday our integration gets random 500 errors on the /tickets endpoint.',
      'high', 'open', '2026-12-17 10:45', null),
  (7, 'Add new team member',
      'I need to add three new agents to our account but the invite link is broken.',
      'medium', 'open', '2026-12-18 08:30', null);
