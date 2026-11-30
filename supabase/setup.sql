-- Run once in Supabase: SQL Editor → New query → paste → Run.
-- Put the shop owner's email in place of OWNER_EMAIL on the line just below (only one place).

create or replace function public.is_shop_owner() returns boolean
  language sql stable as $$ select (auth.jwt() ->> 'email') = 'OWNER_EMAIL' $$;

create table if not exists public.shop (
  id int primary key,
  data jsonb not null,
  updated_at timestamptz default now()
);
alter table public.shop enable row level security;

drop policy if exists "shop read" on public.shop;
drop policy if exists "shop owner insert" on public.shop;
drop policy if exists "shop owner update" on public.shop;
create policy "shop read" on public.shop for select using (true);
create policy "shop owner insert" on public.shop for insert to authenticated
  with check (public.is_shop_owner());
create policy "shop owner update" on public.shop for update to authenticated
  using (public.is_shop_owner())
  with check (public.is_shop_owner());

-- public bucket for bead photos and real photos of finished designs
insert into storage.buckets (id, name, public) values ('shop', 'shop', true)
  on conflict (id) do update set public = true;

drop policy if exists "shop files owner all" on storage.objects;
create policy "shop files owner all" on storage.objects for all to authenticated
  using (bucket_id = 'shop' and public.is_shop_owner())
  with check (bucket_id = 'shop' and public.is_shop_owner());
