create table if not exists docs (
  path text primary key,
  parent text not null,
  data jsonb not null default '{}',
  updated_at timestamptz default now()
);
create index if not exists docs_parent_idx on docs(parent);
alter table docs enable row level security;
create policy "demo open access" on docs for all using (true) with check (true);
create or replace function merge_doc(p text, d jsonb) returns void
language sql as $$ update docs set data = data || d where path = p $$;
alter publication supabase_realtime add table docs;
