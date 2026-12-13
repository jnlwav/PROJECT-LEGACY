-- À exécuter dans Supabase > SQL Editor
create table records(
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  kind text not null,
  project_id uuid references records(id) on delete cascade,
  data jsonb not null default '{}',
  created_at timestamptz default now()
);
create index on records(user_id, kind, project_id);
alter table records enable row level security;
create policy "mes données" on records for all using (user_id = auth.uid()) with check (user_id = auth.uid());
alter publication supabase_realtime add table records;
