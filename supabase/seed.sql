insert into public.stylists (id, full_name, craft) values
  ('aaaa1111-1111-4111-8111-111111111111', 'June Hart', 'Cut'),
  ('bbbb2222-2222-4222-8222-222222222222', 'Omar Said', 'Colour'),
  ('cccc3333-3333-4333-8333-333333333333', 'Yara Cole', 'Cut and colour');

insert into public.services (id, name, minutes, price_cents) values
  ('dddd4444-4444-4444-8444-444444444444', 'Cut', 45, 6500),
  ('eeee5555-5555-4555-8555-555555555555', 'Cut and blow', 70, 8500),
  ('ffff6666-6666-4666-8666-666666666666', 'Colour', 90, 12000),
  ('11117777-7777-4777-8777-777777777777', 'Fringe', 20, 2200);

insert into auth.users (
  instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token
) values
(
  '00000000-0000-0000-0000-000000000000',
  '77777777-7777-4777-8777-777777777777',
  'authenticated', 'authenticated', 'sasha@rowan.test',
  crypt('rowan-sasha', gen_salt('bf')),
  '2025-05-19 09:00:00+00',
  '{"provider":"email","providers":["email"]}',
  '{"full_name":"Sasha Quinn"}',
  '2025-05-19 09:00:00+00', '2025-05-19 09:00:00+00', '', ''
),
(
  '00000000-0000-0000-0000-000000000000',
  '88888888-8888-4888-8888-888888888888',
  'authenticated', 'authenticated', 'chair@rowan.test',
  crypt('rowan-chair', gen_salt('bf')),
  '2025-05-19 09:02:00+00',
  '{"provider":"email","providers":["email"]}',
  '{"full_name":"Chair","role":"staff"}',
  '2025-05-19 09:02:00+00', '2025-05-19 09:02:00+00', '', ''
)
on conflict (id) do nothing;
