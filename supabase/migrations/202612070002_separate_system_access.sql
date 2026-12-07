create table public.susonity_members (
  user_id uuid primary key references auth.users(id) on delete cascade
);

alter table public.susonity_members enable row level security;
revoke all on public.susonity_members from public, anon, authenticated;
grant select on public.susonity_members to authenticated;

create policy "Read own Susonity membership" on public.susonity_members
  for select to authenticated using (user_id = (select auth.uid()));

create policy "Require Susonity membership" on public.susonity_boards
  as restrictive for all to authenticated
  using (exists (select 1 from public.susonity_members where user_id = (select auth.uid())))
  with check (exists (select 1 from public.susonity_members where user_id = (select auth.uid())));

create policy "Exclude Susonity accounts from Pulso" on public.pulso_boards
  as restrictive for all to authenticated
  using (not exists (select 1 from public.susonity_members where user_id = (select auth.uid())))
  with check (not exists (select 1 from public.susonity_members where user_id = (select auth.uid())));
