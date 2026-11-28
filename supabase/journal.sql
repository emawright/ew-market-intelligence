-- ShaqFX private trading journal storage
-- Run after supabase/schema.sql. Only the authenticated ShaqFX admin can access rows.
create table if not exists public.private_journal (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.private_journal enable row level security;

drop policy if exists "Only journal owner admin can read private journal" on public.private_journal;
create policy "Only journal owner admin can read private journal"
on public.private_journal for select to authenticated
using (user_id = (select auth.uid()) and (select public.is_shaqfx_admin()));

drop policy if exists "Only journal owner admin can create private journal" on public.private_journal;
create policy "Only journal owner admin can create private journal"
on public.private_journal for insert to authenticated
with check (user_id = (select auth.uid()) and (select public.is_shaqfx_admin()));

drop policy if exists "Only journal owner admin can update private journal" on public.private_journal;
create policy "Only journal owner admin can update private journal"
on public.private_journal for update to authenticated
using (user_id = (select auth.uid()) and (select public.is_shaqfx_admin()))
with check (user_id = (select auth.uid()) and (select public.is_shaqfx_admin()));

drop policy if exists "Only journal owner admin can delete private journal" on public.private_journal;
create policy "Only journal owner admin can delete private journal"
on public.private_journal for delete to authenticated
using (user_id = (select auth.uid()) and (select public.is_shaqfx_admin()));

grant select, insert, update, delete on public.private_journal to authenticated;
