-- Rulează în Supabase → SQL Editor.
create table events (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  kind text not null check (kind in ('scan', 'location')),
  lat double precision,
  lng double precision,
  accuracy double precision,
  check (kind = 'scan' or (lat between -90 and 90 and lng between -180 and 180))
);

alter table events enable row level security;

-- Proiectele Supabase noi nu mai dau drepturi automat pe tabele noi; RLS de mai jos filtrează în continuare.
grant insert on events to anon;
grant select on events to authenticated;

-- Pagina din tag poate doar să scrie, nu să citească.
create policy "anon insert" on events for insert to anon with check (true);

-- Doar tu (logat în dashboard) poți citi.
create policy "auth read" on events for select to authenticated using (true);
