-- Run this once in Supabase: SQL Editor -> New query -> paste -> Run.
-- One table holds every saved document. Row Level Security makes each signed-in user able to see and change only their own rows.

create table if not exists public.docs (
  user_id    uuid not null default auth.uid() references auth.users (id) on delete cascade,
  path       text not null,
  data       jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, path)
);

alter table public.docs enable row level security;

drop policy if exists "Users manage their own docs" on public.docs;
create policy "Users manage their own docs"
  on public.docs
  for all
  to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

-- Newer Supabase projects do not grant table access automatically. Without these, saving fails with "permission denied for table docs".
-- Only signed-in users get access, and the policy above still limits each person to their own rows.
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.docs to authenticated;
