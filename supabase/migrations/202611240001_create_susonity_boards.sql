create table public.susonity_boards (
  owner_id uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  snapshot jsonb not null check (jsonb_typeof(snapshot) = 'object'),
  revision bigint not null default 1 check (revision > 0)
);

alter table public.susonity_boards enable row level security;
revoke all on public.susonity_boards from anon, authenticated;
grant select, insert, update on public.susonity_boards to authenticated;

create policy "Read own Susonity board" on public.susonity_boards
  for select to authenticated using ((select auth.uid()) = owner_id);
create policy "Create own Susonity board" on public.susonity_boards
  for insert to authenticated with check ((select auth.uid()) = owner_id);
create policy "Update own Susonity board" on public.susonity_boards
  for update to authenticated using ((select auth.uid()) = owner_id)
  with check ((select auth.uid()) = owner_id);
