-- Rulează în Supabase → SQL Editor, după supabase.sql.
create table tags (
  id text primary key default substr(md5(random()::text), 1, 10),
  name text not null check (length(name) between 1 and 60),
  created_at timestamptz not null default now()
);

alter table tags enable row level security;
grant select, insert, update, delete on tags to authenticated;
create policy "auth all" on tags for all to authenticated using (true) with check (true);

-- Un ID de tag inexistent e respins de foreign key, deci pagina publică nu poate inventa tag-uri.
alter table events add column tag_id text references tags(id) on delete cascade;
create index on events (tag_id, kind);

-- Counter-e exacte per tag, calculate în baza de date.
create view tag_stats with (security_invoker = true) as
select t.id, t.name, t.created_at,
  count(e.id) filter (where e.kind = 'scan') as scans,
  count(e.id) filter (where e.kind = 'location') as locations,
  max(e.created_at) filter (where e.kind = 'scan') as last_scan
from tags t
left join events e on e.tag_id = t.id
group by t.id;

grant select on tag_stats to authenticated;
