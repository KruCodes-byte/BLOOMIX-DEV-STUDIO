-- Run in the Supabase SQL editor. Create an Auth user for each studio admin.
create table if not exists public.studio_admins (
  user_id uuid primary key references auth.users(id) on delete cascade
);
alter table public.studio_admins enable row level security;
drop policy if exists "Admins can read their own membership" on public.studio_admins;
create policy "Admins can read their own membership" on public.studio_admins for select to authenticated using (auth.uid() = user_id);

create table if not exists public.leads (
  id uuid primary key default gen_random_uuid(),
  name text,
  email text,
  contact text,
  kind text not null default 'project',
  project_type text,
  details text,
  reference text,
  budget text,
  deadline date,
  message text,
  status text not null default 'new',
  created_at timestamptz not null default now()
);
create table if not exists public.projects (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  category text,
  summary text,
  status text not null default 'draft',
  created_at timestamptz not null default now()
);
create table if not exists public.insights (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text,
  summary text,
  status text not null default 'draft',
  created_at timestamptz not null default now()
);
alter table public.leads enable row level security;
alter table public.projects enable row level security;
alter table public.insights enable row level security;
drop policy if exists "Public can submit leads" on public.leads;
create policy "Public can submit leads" on public.leads for insert to anon, authenticated with check (true);
drop policy if exists "Admins manage leads" on public.leads;
create policy "Admins manage leads" on public.leads for all to authenticated using (exists (select 1 from public.studio_admins where user_id = auth.uid())) with check (exists (select 1 from public.studio_admins where user_id = auth.uid()));
drop policy if exists "Public can read published projects" on public.projects;
create policy "Public can read published projects" on public.projects for select to anon, authenticated using (status = 'published');
drop policy if exists "Admins manage projects" on public.projects;
create policy "Admins manage projects" on public.projects for all to authenticated using (exists (select 1 from public.studio_admins where user_id = auth.uid())) with check (exists (select 1 from public.studio_admins where user_id = auth.uid()));
drop policy if exists "Public can read published insights" on public.insights;
create policy "Public can read published insights" on public.insights for select to anon, authenticated using (status = 'published');
drop policy if exists "Admins manage insights" on public.insights;
create policy "Admins manage insights" on public.insights for all to authenticated using (exists (select 1 from public.studio_admins where user_id = auth.uid())) with check (exists (select 1 from public.studio_admins where user_id = auth.uid()));

-- After creating a user in Supabase Authentication > Users, grant studio access:
-- insert into public.studio_admins (user_id) values ('AUTH_USER_UUID');
