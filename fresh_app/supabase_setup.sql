-- ALAA DESIGNER fresh app database
-- Run this script in the SQL Editor of the NEW Supabase project.
create extension if not exists pgcrypto;

create table if not exists public.app_admins (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

create table if not exists public.app_services (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text not null default '',
  image_url text,
  is_active boolean not null default true,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.app_projects (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text not null default '',
  category text not null default 'عام',
  image_url text,
  is_active boolean not null default true,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.app_packages (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text not null default '',
  features jsonb not null default '[]'::jsonb,
  image_url text,
  price_text text not null default 'عند الطلب',
  is_active boolean not null default true,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.app_offers (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text not null default '',
  image_url text,
  starts_at timestamptz,
  ends_at timestamptz,
  is_active boolean not null default true,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.app_requests (
  id uuid primary key default gen_random_uuid(),
  customer_name text not null,
  phone text,
  service_title text not null,
  details text not null default '',
  status text not null default 'جديد',
  created_at timestamptz not null default now()
);

create index if not exists app_services_active_order_idx on public.app_services (is_active, sort_order);
create index if not exists app_projects_active_order_idx on public.app_projects (is_active, sort_order);
create index if not exists app_packages_active_order_idx on public.app_packages (is_active, sort_order);
create index if not exists app_offers_active_order_idx on public.app_offers (is_active, sort_order);
create index if not exists app_requests_created_idx on public.app_requests (created_at desc);

alter table public.app_admins enable row level security;
alter table public.app_services enable row level security;
alter table public.app_projects enable row level security;
alter table public.app_packages enable row level security;
alter table public.app_offers enable row level security;
alter table public.app_requests enable row level security;

create or replace function public.is_alaa_admin()
returns boolean language sql stable security definer
set search_path = public
as $$
  select exists (select 1 from public.app_admins where user_id = auth.uid());
$$;

drop policy if exists "admins read admin list" on public.app_admins;
create policy "admins read admin list" on public.app_admins
for select to authenticated using (public.is_alaa_admin());

do $$
declare t text;
begin
  foreach t in array array['app_services','app_projects','app_packages','app_offers'] loop
    execute format('drop policy if exists "public read active %s" on public.%I', t, t);
    execute format('create policy "public read active %s" on public.%I for select to anon, authenticated using (is_active = true)', t, t);
    execute format('drop policy if exists "admins manage %s" on public.%I', t, t);
    execute format('create policy "admins manage %s" on public.%I for all to authenticated using (public.is_alaa_admin()) with check (public.is_alaa_admin())', t, t);
  end loop;
end $$;

drop policy if exists "public submit requests" on public.app_requests;
create policy "public submit requests" on public.app_requests
for insert to anon, authenticated with check (status = 'جديد');
drop policy if exists "admins manage requests" on public.app_requests;
create policy "admins manage requests" on public.app_requests
for all to authenticated using (public.is_alaa_admin()) with check (public.is_alaa_admin());

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('portfolio-images', 'portfolio-images', true, 8388608,
        array['image/jpeg','image/png','image/webp','image/gif'])
on conflict (id) do update set public = true, file_size_limit = 8388608,
  allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "public view portfolio images" on storage.objects;
create policy "public view portfolio images" on storage.objects
for select to anon, authenticated using (bucket_id = 'portfolio-images');
drop policy if exists "admins upload portfolio images" on storage.objects;
create policy "admins upload portfolio images" on storage.objects
for insert to authenticated with check (bucket_id = 'portfolio-images' and public.is_alaa_admin());
drop policy if exists "admins update portfolio images" on storage.objects;
create policy "admins update portfolio images" on storage.objects
for update to authenticated using (bucket_id = 'portfolio-images' and public.is_alaa_admin())
with check (bucket_id = 'portfolio-images' and public.is_alaa_admin());
drop policy if exists "admins delete portfolio images" on storage.objects;
create policy "admins delete portfolio images" on storage.objects
for delete to authenticated using (bucket_id = 'portfolio-images' and public.is_alaa_admin());

-- After creating the first admin account in Supabase Auth, run:
-- insert into public.app_admins (user_id) values ('YOUR_AUTH_USER_UUID');
