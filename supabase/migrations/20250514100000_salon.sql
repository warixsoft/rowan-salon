-- Rowan: salon services and chair bookings.

create extension if not exists "pgcrypto";

create table public.profiles (
  id uuid primary key references auth.users on delete cascade,
  full_name text not null,
  email text,
  role text not null default 'guest' check (role in ('guest', 'staff')),
  created_at timestamptz not null default now()
);

create table public.stylists (
  id uuid primary key default gen_random_uuid(),
  full_name text not null,
  craft text not null
);

create table public.services (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  minutes integer not null,
  price_cents integer not null
);

create table public.bookings (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  stylist_id uuid not null references public.stylists (id),
  service_id uuid not null references public.services (id),
  starts_at timestamptz not null,
  status text not null default 'booked' check (status in ('booked', 'done', 'cancelled')),
  created_at timestamptz not null default now()
);

create index bookings_starts_idx on public.bookings (starts_at);
create index bookings_user_idx on public.bookings (user_id);

alter table public.profiles enable row level security;
alter table public.stylists enable row level security;
alter table public.services enable row level security;
alter table public.bookings enable row level security;

create or replace function public.is_staff()
returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.profiles where id = auth.uid() and role = 'staff');
$$;

create policy "profiles self or staff" on public.profiles for select using (id = auth.uid() or public.is_staff());
create policy "profiles self update" on public.profiles for update using (id = auth.uid());
create policy "stylists readable" on public.stylists for select using (true);
create policy "services readable" on public.services for select using (true);
create policy "bookings self or staff" on public.bookings for select
  using (user_id = auth.uid() or public.is_staff());
create policy "bookings insert self" on public.bookings for insert
  with check (user_id = auth.uid());

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, full_name, email, role)
  values (
    new.id,
    coalesce(new.raw_user_meta_data->>'full_name', split_part(new.email, '@', 1)),
    new.email,
    coalesce(new.raw_user_meta_data->>'role', 'guest')
  );
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
  for each row execute procedure public.handle_new_user();

create or replace function public.book_chair(
  stylist uuid,
  service uuid,
  starts timestamptz
) returns uuid language plpgsql security definer set search_path = public as $$
declare
  uid uuid := auth.uid();
  clash int;
  bid uuid;
begin
  if uid is null then raise exception 'Not signed in'; end if;
  select count(*) into clash from public.bookings
    where stylist_id = stylist and status = 'booked' and starts_at = starts;
  if clash > 0 then raise exception 'That chair is taken'; end if;
  insert into public.bookings (user_id, stylist_id, service_id, starts_at)
  values (uid, stylist, service, starts)
  returning id into bid;
  return bid;
end;
$$;

grant execute on function public.book_chair(uuid, uuid, timestamptz) to authenticated;
grant execute on function public.is_staff() to authenticated;
