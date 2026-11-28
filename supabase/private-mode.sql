-- ShaqFX private single-owner mode
-- Run in Supabase SQL Editor after schema.sql.
-- Existing member accounts are not deleted; all application tables become admin-only.

drop policy if exists "Members read own profile and admins read all" on public.profiles;
create policy "Only owner admin reads profiles"
on public.profiles for select to authenticated
using ((select public.is_shaqfx_admin()));

drop policy if exists "Authenticated members read published market posts" on public.market_posts;
create policy "Only owner admin reads market posts"
on public.market_posts for select to authenticated
using ((select public.is_shaqfx_admin()));

drop policy if exists "Authenticated users read announcements" on public.announcements;
create policy "Only owner admin reads announcements"
on public.announcements for select to authenticated
using ((select public.is_shaqfx_admin()));

drop policy if exists "Users read own notification receipts" on public.notification_reads;
create policy "Only owner admin reads notification receipts"
on public.notification_reads for select to authenticated
using ((select public.is_shaqfx_admin()));

drop policy if exists "Users mark own notifications read" on public.notification_reads;
create policy "Only owner admin creates notification receipts"
on public.notification_reads for insert to authenticated
with check ((select public.is_shaqfx_admin()) and user_id = (select auth.uid()));

drop policy if exists "Users clear own notification receipts" on public.notification_reads;
create policy "Only owner admin deletes notification receipts"
on public.notification_reads for delete to authenticated
using ((select public.is_shaqfx_admin()) and user_id = (select auth.uid()));

-- Admin-only write policies already exist for market_posts and announcements.
-- private_journal policies are already restricted to the authenticated admin owner.
