-- Tablas y reglas de seguridad para "Repaso de chino".
-- Pégalo en Supabase → SQL Editor → New query y pulsa Run.

-- Progreso de cada persona (racha, puntos, tarjetas...). Solo lo ve y lo cambia su dueña.
create table if not exists public.progress (
  user_id uuid primary key references auth.users (id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.progress enable row level security;
create policy "progreso: leer el mío" on public.progress for select using (auth.uid() = user_id);
create policy "progreso: crear el mío" on public.progress for insert with check (auth.uid() = user_id);
create policy "progreso: cambiar el mío" on public.progress for update using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Perfil: nombre, ranita, puntos y racha. Lo pueden ver las personas que han entrado
-- (para un futuro ranking de la clase), pero cada una solo cambia el suyo.
create table if not exists public.profiles (
  user_id uuid primary key references auth.users (id) on delete cascade,
  name text not null check (char_length(name) between 1 and 24),
  avatar text,
  total integer not null default 0,
  streak integer not null default 0,
  updated_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
create policy "perfiles: verlos al entrar" on public.profiles for select to authenticated using (true);
create policy "perfiles: crear el mío" on public.profiles for insert with check (auth.uid() = user_id);
create policy "perfiles: cambiar el mío" on public.profiles for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
