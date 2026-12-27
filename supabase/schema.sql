
create type public.app_role as enum ('admin','member');

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  role public.app_role not null default 'member',
  created_at timestamptz not null default now()
);

create table public.registration_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  email text,
  status text not null check (status in ('Pending','Selesai','Gagal')),
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.registration_logs enable row level security;

create policy "Users can read own profile"
on public.profiles for select
using (auth.uid() = id);

create policy "Users can read own logs"
on public.registration_logs for select
using (auth.uid() = user_id);

create policy "Users can insert own logs"
on public.registration_logs for insert
with check (auth.uid() = user_id);
