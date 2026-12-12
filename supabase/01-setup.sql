-- CCAS Swimming Carnival, Swim Opt 2.0: database setup for Supabase.
-- Paste the whole file into the Supabase SQL editor and press Run. Safe to run again.
--
-- One table per collection. Each row is one document: id, doc (JSON), updated_at.
-- Security: each device signs in anonymously, then claim_role(PIN hash) gives it a job.
-- Row-level security reads that job to decide what the device can read and write.

-- ---------- private schema (never reachable from the page) ----------
create schema if not exists private;
revoke all on schema private from public, anon;

create table if not exists private.pins (
  role text primary key,
  hash text not null,
  test_hash text not null
);
create table if not exists private.sessions (
  user_id uuid primary key,
  role text not null,
  year text,
  at timestamptz not null default now()
);
create table if not exists private.pin_tries (
  user_id uuid not null,
  at timestamptz not null default now()
);
create index if not exists pin_tries_at on private.pin_tries (at);
alter table private.pins enable row level security;
alter table private.sessions enable row level security;
alter table private.pin_tries enable row level security;
revoke all on all tables in schema private from public, anon, authenticated;

-- Test PINs (decision 88; 6 digits since Swim Opt 2.32, decision 203): Marshal 111111, Place Judge 222222,
-- Recorder 333333, Time Slips 444444, Announcer 555555, Carnival Organiser 999999.
-- Stored as the same hash the page makes. Running this file again keeps any PIN already changed.
insert into private.pins (role, hash, test_hash) values
  ('marshal',   '143986b2', '143986b2'),
  ('judge',     'da58ea4',  'da58ea4'),
  ('recorder',  'b3b8594a', 'b3b8594a'),
  ('slips',     '1f77068',  '1f77068'),
  ('announcer', 'a698571a', 'a698571a'),
  ('org',       '73a21932', '73a21932')
on conflict (role) do nothing;

-- Swim Opt 2.32 (decision 203): PINs are now 6 digits. A server still on the old 4-digit test PINs
-- (1111 and so on) moves to the new test PINs, and any PIN changed earlier goes back to its test PIN,
-- because a 4-digit PIN can no longer be typed. Set new PINs in Setup afterwards.
-- This happens once: after it, no row holds an old test hash, so running the file again changes nothing.
update private.pins p set hash = m.new, test_hash = m.new
  from (values ('marshal', 'ad5c28bc', '143986b2'), ('judge', 'e71d4378', 'da58ea4'),
               ('recorder', '37799a1c', 'b3b8594a'), ('slips', 'ac6c05b0', '1f77068'),
               ('announcer', 'de198c1c', 'a698571a'), ('org', '276fbdc', '73a21932')) as m(role, old, new)
  where p.role = m.role and p.test_hash = m.old;

-- ---------- document tables ----------
do $$
declare t text;
begin
  foreach t in array array['config','roster','extras','heats','times','finish','slips','records','counter','years','archive'] loop
    execute format('create table if not exists public.%I (id text primary key, doc jsonb not null, updated_at timestamptz not null default now())', t);
    execute format('alter table public.%I enable row level security', t);
    execute format('revoke all on public.%I from public, anon', t);
    execute format('grant select, insert, update, delete on public.%I to authenticated', t);
  end loop;
end $$;

-- ---------- helpers ----------
create or replace function private.my_role() returns text
language sql stable security definer set search_path = '' as $$
  select role from private.sessions where user_id = auth.uid()
$$;

create or replace function private.in_past() returns boolean
language sql stable security definer set search_path = '' as $$
  select coalesce((select year is not null from private.sessions where user_id = auth.uid()), false)
$$;

create or replace function private.is_locked() returns boolean
language sql stable security definer set search_path = '' as $$
  select coalesce((select (doc->>'locked')::boolean from public.config where id = 'main'), false)
$$;

-- Swim Opt 2.31 (decisions 197 and 199): one year can hold two carnivals (Secondary and Primary).
-- The first carnival's ids are as before (main, race, r0001, F, M); the second carnival's start with 'b_'
-- (b_main, b_race, b_r0001, b_F). Kept years: 2027 and b_2027. Photos: r0001.jpg and b_r0001.jpg.
-- Only one carnival runs at a time: config 'running' holds its key ('' or 'b_'). Every job PIN works on the
-- running carnival only; the organiser can set up either one.
create or replace function private.carn_of(row_id text) returns text
language sql immutable set search_path = '' as $$
  select case when coalesce(row_id, '') like 'b\_%' then 'b_' else '' end
$$;
create or replace function private.running_key() returns text
language sql stable security definer set search_path = '' as $$
  select case when (select doc->>'key' from public.config where id = 'running') = 'b_' then 'b_' else '' end
$$;
create or replace function private.locked_for(carn text) returns boolean
language sql stable security definer set search_path = '' as $$
  select coalesce((select (doc->>'locked')::boolean from public.config where id = coalesce(carn, '') || 'main'), false)
$$;

-- Who can write each collection. The organiser writes everything (but not while a past year is open).
-- When results are locked, only the organiser can write. Swim Opt 2.31: a job writes only to the running
-- carnival (row_id says which carnival a row belongs to).
create or replace function private.can_write_row(tbl text, row_id text) returns boolean
language plpgsql stable security definer set search_path = '' as $$
declare r text := private.my_role(); k text := private.carn_of(row_id);
begin
  if r is null or private.in_past() then return false; end if;
  if r = 'org' then return true; end if;
  if k <> private.running_key() or private.locked_for(k) then return false; end if;
  return case tbl
    when 'heats'  then r = 'marshal'
    when 'extras' then r = 'marshal'
    when 'finish' then r in ('judge', 'slips')  -- slips: multitimer places (decision 121)
    when 'times'  then r in ('recorder', 'slips')
    when 'slips'  then r = 'slips'
    when 'photos' then r = 'slips'
    else false
  end;
end $$;
create or replace function private.can_write(tbl text) returns boolean
language sql stable security definer set search_path = '' as $$
  select private.can_write_row(tbl, '')
$$;

-- Deep merge, the same as the page's update() in test mode.
create or replace function private.jsonb_merge(a jsonb, b jsonb) returns jsonb
language sql immutable set search_path = '' as $$
  select case when jsonb_typeof(a) = 'object' then a else '{}'::jsonb end
    || coalesce((
      select jsonb_object_agg(k, case
        when jsonb_typeof(v) = 'object' and jsonb_typeof(a->k) = 'object' then private.jsonb_merge(a->k, v)
        else v end)
      from jsonb_each(b) as e(k, v)
    ), '{}'::jsonb)
$$;

grant usage on schema private to authenticated;
revoke all on all functions in schema private from public, anon;
grant execute on function private.my_role(), private.in_past(), private.is_locked(),
  private.can_write(text), private.jsonb_merge(jsonb, jsonb), private.carn_of(text), private.running_key(),
  private.locked_for(text), private.can_write_row(text, text) to authenticated;

-- Swim Opt 2.11: every saved document gets the server's clock as updated_at, never the phone's.
-- The parent page uses the newest updated_at to tell whether anything changed.
create or replace function private.touch() returns trigger
language plpgsql set search_path = '' as $$
begin
  new.updated_at := now();
  return new;
end $$;
revoke all on function private.touch() from public, anon;
do $$
declare t text;
begin
  foreach t in array array['config','roster','extras','heats','times','finish','slips','records','counter','years','archive'] loop
    execute format('drop trigger if exists touch on public.%I', t);
    execute format('create trigger touch before insert or update on public.%I for each row execute function private.touch()', t);
  end loop;
end $$;

-- ---------- row-level security on the document tables ----------
do $$
declare t text;
begin
  foreach t in array array['config','roster','extras','heats','times','finish','slips','records','counter','years','archive'] loop
    execute format('drop policy if exists "job can read" on public.%I', t);
    execute format('drop policy if exists "job can add" on public.%I', t);
    execute format('drop policy if exists "job can change" on public.%I', t);
    execute format('drop policy if exists "job can delete" on public.%I', t);
    execute format('create policy "job can read" on public.%I for select to authenticated using (private.my_role() is not null)', t);
    execute format('create policy "job can add" on public.%I for insert to authenticated with check (private.can_write_row(%L, id))', t, t);
    execute format('create policy "job can change" on public.%I for update to authenticated using (private.can_write_row(%L, id)) with check (private.can_write_row(%L, id))', t, t, t);
    execute format('create policy "job can delete" on public.%I for delete to authenticated using (private.can_write_row(%L, id))', t, t);
  end loop;
end $$;

-- Swim Opt 2.2 (decision 114): the Recorder may fill or change lanes, but only on a race already sent
-- (the heat row must exist), and not when results are locked or a past year is open.
create or replace function private.recorder_heat(row_id text) returns boolean
language sql stable security definer set search_path = '' as $$
  select private.my_role() = 'recorder' and not private.in_past()
    and private.carn_of(row_id) = private.running_key() and not private.locked_for(private.carn_of(row_id))
    and exists (select 1 from public.heats h where h.id = row_id)
$$;
revoke all on function private.recorder_heat(text) from public, anon;
grant execute on function private.recorder_heat(text) to authenticated;
drop policy if exists "job can add" on public.heats;
drop policy if exists "job can change" on public.heats;
create policy "job can add" on public.heats for insert to authenticated
  with check (private.can_write_row('heats', id) or private.recorder_heat(id));
create policy "job can change" on public.heats for update to authenticated
  using (private.can_write_row('heats', id) or private.recorder_heat(id))
  with check (private.can_write_row('heats', id) or private.recorder_heat(id));
-- The Recorder may change only the lanes (and the time of the change), nothing else in a race.
-- Swim Opt 2.7 (A1, decisions 134 and 135): the Recorder may also cancel a race sent in error
-- (cancelled, cancelAt) and clear it for a re-swim (gen).
create or replace function private.heats_recorder_lanes_only() returns trigger
language plpgsql security definer set search_path = '' as $$
begin
  if not private.can_write_row('heats', new.id) and private.my_role() = 'recorder'
     and (new.doc - 'lanes' - 'edited' - 'cancelled' - 'cancelAt' - 'gen')
         is distinct from (old.doc - 'lanes' - 'edited' - 'cancelled' - 'cancelAt' - 'gen') then
    raise exception 'The Recorder can only change lanes' using errcode = '42501';
  end if;
  return new;
end $$;
drop trigger if exists heats_recorder_lanes_only on public.heats;
create trigger heats_recorder_lanes_only before update on public.heats
  for each row execute function private.heats_recorder_lanes_only();

-- Swim Opt 2.11: multitimer times (src 'multi') are merged the same way.
-- Swim Opt 2.7 (decision 136): a slip photo never overwrites what the Recorder typed, even when it waits
-- in the phone's queue and arrives late. A lane typed by the Recorder, or given a status (DNS, DQ,
-- No time), keeps its value; a different slip time is kept beside it as "slip" for the Recorder to pick.
-- A checked race stays checked when the slip changes nothing. The same as lateSlip() in js/core.js.
create or replace function private.times_slip_merge() returns trigger
language plpgsql security definer set search_path = '' as $$
declare l text; o jsonb; n jsonb; ol jsonb; nl jsonb; lanes jsonb := '{}'::jsonb; changed boolean := false;
begin
  if private.my_role() is distinct from 'slips' or coalesce(new.doc->>'src', '') not in ('photo', 'multi') then return new; end if;
  -- Swim Opt 2.11: a send from before a re-swim (an older gen) never replaces the re-swim's times
  if coalesce((new.doc->>'gen')::int, 0) < coalesce((old.doc->>'gen')::int, 0) then return old; end if;
  if coalesce((old.doc->>'gen')::int, 0) <> coalesce((new.doc->>'gen')::int, 0) then return new; end if;
  ol := case when jsonb_typeof(old.doc->'lanes') = 'object' then old.doc->'lanes' else '{}'::jsonb end;
  nl := case when jsonb_typeof(new.doc->'lanes') = 'object' then new.doc->'lanes' else '{}'::jsonb end;
  for l in select k from jsonb_object_keys(ol) k union select k from jsonb_object_keys(nl) k loop
    o := ol->l; n := nl->l;
    if o is not null and (o->>'src' = 'typed' or o->>'st' in ('DNS', 'DQ', 'NT')) then
      if n is not null and jsonb_typeof(n->'t') = 'number' and (n->'t') is distinct from (o->'t') then
        o := jsonb_set(o, '{slip}', n->'t');
      else
        o := o - 'slip';
      end if;
      lanes := lanes || jsonb_build_object(l, o);
    elsif n is not null then
      lanes := lanes || jsonb_build_object(l, n);
      if o is null or (o->'t') is distinct from (n->'t') or (o->'st') is distinct from (n->'st') then changed := true; end if;
    else
      lanes := lanes || jsonb_build_object(l, o);
    end if;
  end loop;
  new.doc := jsonb_set(new.doc, '{lanes}', lanes);
  if not changed and coalesce((old.doc->>'checked')::boolean, false) then
    new.doc := new.doc || jsonb_build_object('checked', true, 'checkedAt', old.doc->'checkedAt');
    if old.doc ? 'checkedBy' then new.doc := new.doc || jsonb_build_object('checkedBy', old.doc->'checkedBy'); end if;
  end if;
  return new;
end $$;
drop trigger if exists times_slip_merge on public.times;
create trigger times_slip_merge before update on public.times
  for each row execute function private.times_slip_merge();

-- Swim Opt 2.11: the same for the places and slip record a Time Slips phone sends (multitimer or photo):
-- one that waited in the queue from before a re-swim never replaces the re-swim's.
create or replace function private.slips_keep_newer() returns trigger
language plpgsql security definer set search_path = '' as $$
begin
  if private.my_role() is not distinct from 'slips'
     and coalesce((new.doc->>'gen')::int, 0) < coalesce((old.doc->>'gen')::int, 0) then return old; end if;
  return new;
end $$;
drop trigger if exists slips_keep_newer on public.finish;
create trigger slips_keep_newer before update on public.finish
  for each row execute function private.slips_keep_newer();
drop trigger if exists slips_keep_newer on public.slips;
create trigger slips_keep_newer before update on public.slips
  for each row execute function private.slips_keep_newer();

-- Swim Opt 2.12 (decision 154): multitimer places skip a lane the Recorder has marked DNS, DQ or No time,
-- even when the send waited in the phone's queue. The phone sends its whole tap order (taps) and how many
-- places (n); the places are the first n tapped lanes without one of those statuses in the race's times.
create or replace function private.multi_places() returns trigger
language plpgsql security definer set search_path = '' as $$
declare t jsonb; top jsonb := '[]'::jsonb; l jsonb; k int := 0; n int;
begin
  if private.my_role() is distinct from 'slips' or coalesce(new.doc->>'multi', '') <> 'true'
     or coalesce(jsonb_typeof(new.doc->'taps'), '') <> 'array' then return new; end if;
  select doc into t from public.times where id = new.id;
  if t is null or coalesce((t->>'gen')::int, 0) <> coalesce((new.doc->>'gen')::int, 0) then return new; end if;
  n := coalesce((new.doc->>'n')::int, 4);
  for l in select value from jsonb_array_elements(new.doc->'taps') loop
    exit when k >= n;
    if coalesce(t->'lanes'->(l #>> '{}')->>'st', '') not in ('DNS', 'DQ', 'NT') then
      top := top || jsonb_build_array(l); k := k + 1;
    end if;
  end loop;
  new.doc := new.doc || jsonb_build_object('seq', top,
    'order', coalesce((select jsonb_agg(jsonb_build_array(v) order by i) from jsonb_array_elements(top) with ordinality as e(v, i)), '[]'::jsonb));
  return new;
end $$;
drop trigger if exists multi_places on public.finish;
create trigger multi_places before insert or update on public.finish
  for each row execute function private.multi_places();

-- ---------- PINs ----------
-- Every wrong PIN is counted. More than 5 wrong in 5 minutes on one device,
-- or 100 wrong in 10 minutes in total, and every PIN is refused for a while.
create or replace function private.too_many_tries() returns boolean
language sql stable security definer set search_path = '' as $$
  select (select count(*) from private.pin_tries where user_id = auth.uid() and at > now() - interval '5 minutes') >= 5
      or (select count(*) from private.pin_tries where at > now() - interval '10 minutes') >= 100
$$;

create or replace function public.claim_role(pin_hash text) returns text
language plpgsql volatile security definer set search_path = '' as $$
declare uid uuid := auth.uid(); r text;
begin
  if uid is null then return null; end if;
  delete from private.pin_tries where at < now() - interval '1 day';
  if private.too_many_tries() then return null; end if;
  select role into r from private.pins where hash = pin_hash;
  if r is null then
    insert into private.pin_tries (user_id) values (uid);
    return null;
  end if;
  insert into private.sessions (user_id, role, year, at) values (uid, r, null, now())
    on conflict (user_id) do update set role = excluded.role, year = null, at = now();
  return r;
end $$;

create or replace function public.my_role() returns text
language sql stable security definer set search_path = '' as $$
  select private.my_role()
$$;

create or replace function public.release_role() returns void
language sql volatile security definer set search_path = '' as $$
  delete from private.sessions where user_id = auth.uid()
$$;

-- Only the organiser picks the year (decision 95). 'current' means the live carnival.
create or replace function public.set_year(y text) returns void
language sql volatile security definer set search_path = '' as $$
  update private.sessions set year = nullif(y, 'current') where user_id = auth.uid() and role = 'org'
$$;

-- Used by Start a new carnival, which asks for the organiser PIN again.
create or replace function public.check_pin(job text, pin_hash text) returns boolean
language plpgsql volatile security definer set search_path = '' as $$
declare ok boolean;
begin
  if private.my_role() is distinct from 'org' or private.too_many_tries() then return false; end if;
  ok := exists (select 1 from private.pins where role = job and hash = pin_hash);
  if not ok then insert into private.pin_tries (user_id) values (auth.uid()); end if;
  return ok;
end $$;

-- The organiser changes PINs by saving config/main with pins in it.
-- The hashes go into private.pins; config/main only keeps "set" for each changed PIN,
-- so no job can read a PIN hash. Every PIN must be different.
create or replace function private.config_pins() returns trigger
language plpgsql security definer set search_path = '' as $$
declare k text; v text; marks jsonb;
begin
  -- Swim Opt 2.31 (decision 198): both carnivals use the same six PINs, kept with the first carnival (main)
  if new.id <> 'main' then
    if jsonb_typeof(new.doc) = 'object' then new.doc := new.doc - 'pins'; end if;
    return new;
  end if;
  if jsonb_typeof(new.doc->'pins') = 'object' then
    for k, v in select key, value #>> '{}' from jsonb_each(new.doc->'pins') loop
      if v is not null and v <> 'set' then
        update private.pins set hash = v where role = k;
      end if;
    end loop;
    if (select count(distinct hash) from private.pins) < (select count(*) from private.pins) then
      raise exception 'Every PIN must be different' using errcode = '23505';
    end if;
  end if;
  select coalesce(jsonb_object_agg(role, 'set'), '{}'::jsonb) into marks from private.pins where hash <> test_hash;
  new.doc := jsonb_set(new.doc, '{pins}', marks);
  return new;
end $$;

drop trigger if exists config_pins on public.config;
create trigger config_pins before insert or update on public.config
  for each row execute function private.config_pins();
-- Swim Opt 2.32: after the reset above, Setup must not still show "Changed" for a PIN that is back to
-- its test PIN. Saving config/main again makes the trigger rebuild the marks. Only runs when a mark is wrong.
update public.config set doc = doc - 'pins'
  where id = 'main' and coalesce(doc->'pins', '{}'::jsonb) <> '{}'::jsonb
    and not exists (select 1 from private.pins where hash <> test_hash);

-- ---------- race numbers (decisions 40 and 42) ----------
-- One sequence all day. The row lock makes two marshals pressing at once wait in turn,
-- so numbers come out in arrival order with no gaps or repeats.
-- Swim Opt 2.31: each carnival has its own race numbers (counter race and b_race).
drop function if exists public.next_race(text);
create or replace function public.next_race(dev text, carn text default '') returns integer
language plpgsql volatile security definer set search_path = '' as $$
declare n integer; r text := private.my_role(); k text := private.carn_of(carn);
begin
  if r is null or r not in ('marshal', 'org') or private.in_past()
     or (r <> 'org' and (private.locked_for(k) or k <> private.running_key())) then
    raise exception 'This job cannot send heats' using errcode = '42501';
  end if;
  insert into public.counter (id, doc) values (k || 'race', '{"next":1}') on conflict (id) do nothing;
  select coalesce((doc->>'next')::integer, 1) into n from public.counter where id = k || 'race' for update;
  update public.counter
    set doc = jsonb_build_object('next', n + 1, 'by', dev, 'at', floor(extract(epoch from now()) * 1000)::bigint),
        updated_at = now()
    where id = k || 'race';
  return n;
end $$;

-- ---------- update() with a deep merge, checked by row-level security ----------
create or replace function public.doc_update(tbl text, doc_id text, patch jsonb) returns void
language plpgsql volatile security invoker set search_path = '' as $$
begin
  if tbl not in ('config','roster','extras','heats','times','finish','slips','records','counter','years','archive') then
    raise exception 'Unknown collection %', tbl using errcode = '22023';
  end if;
  execute format(
    'insert into public.%I as t (id, doc, updated_at) values ($1, $2, now())
     on conflict (id) do update set doc = private.jsonb_merge(t.doc, excluded.doc), updated_at = now()', tbl)
    using doc_id, patch;
end $$;

-- ---------- Clear practice data (decision 140), Swim Opt 2.30 (problem 28) ----------
-- One call on the server, all or nothing: every race, time, place, slip record and added swimmer goes,
-- the race number goes back to 1, results are unlocked and the run gets a new id. Students, settings,
-- records and kept years stay. It no longer depends on the Organiser's own copy, or on the page staying
-- open. The slip photos are then removed by the page (Supabase only lets the Storage API delete files).
-- Only the Carnival Organiser, and not while a past year is open. "where true": Supabase refuses a
-- delete with no where.
-- Swim Opt 2.31: clears one carnival only (carn '' or 'b_'); the other carnival is not touched.
drop function if exists public.clear_practice(text);
create or replace function public.clear_practice(run_id text, carn text default '') returns integer
language plpgsql volatile security definer set search_path = '' as $$
declare n integer; k text := private.carn_of(carn);
begin
  if private.my_role() is distinct from 'org' or private.in_past() then
    raise exception 'Only the Carnival Organiser can clear practice data' using errcode = '42501';
  end if;
  select count(*) into n from public.heats where private.carn_of(id) = k;
  delete from public.heats where private.carn_of(id) = k;
  delete from public.times where private.carn_of(id) = k;
  delete from public.finish where private.carn_of(id) = k;
  delete from public.slips where private.carn_of(id) = k;
  delete from public.extras where private.carn_of(id) = k;
  insert into public.counter (id, doc) values (k || 'race', '{"next":1}') on conflict (id) do nothing;
  update public.counter
    set doc = jsonb_build_object('next', 1, 'at', floor(extract(epoch from now()) * 1000)::bigint)
    where id = k || 'race';
  update public.config
    set doc = doc || jsonb_build_object('locked', false, 'lockedAt', null, 'runId', coalesce(run_id, ''), 'notSwum', '[]'::jsonb)
    where id = k || 'main';
  return n;
end $$;

-- Swim Opt 2.31: the key of the running carnival. The page also uses it to tell whether this file has been run.
create or replace function public.running_key() returns text
language sql stable security definer set search_path = '' as $$
  select case when private.my_role() is null then null else private.running_key() end
$$;

revoke all on function public.claim_role(text), public.my_role(), public.release_role(), public.set_year(text),
  public.check_pin(text, text), public.next_race(text, text), public.doc_update(text, text, jsonb),
  public.clear_practice(text, text), public.running_key() from public, anon;
grant execute on function public.claim_role(text), public.my_role(), public.release_role(), public.set_year(text),
  public.check_pin(text, text), public.next_race(text, text), public.doc_update(text, text, jsonb),
  public.clear_practice(text, text), public.running_key() to authenticated;

-- ---------- slip photos: private bucket "slips" ----------
insert into storage.buckets (id, name, public) values ('slips', 'slips', false) on conflict (id) do nothing;
drop policy if exists "slips photos read" on storage.objects;
drop policy if exists "slips photos add" on storage.objects;
drop policy if exists "slips photos change" on storage.objects;
drop policy if exists "slips photos delete" on storage.objects;
create policy "slips photos read" on storage.objects for select to authenticated
  using (bucket_id = 'slips' and private.my_role() is not null);
create policy "slips photos add" on storage.objects for insert to authenticated
  with check (bucket_id = 'slips' and private.can_write_row('photos', name));
create policy "slips photos change" on storage.objects for update to authenticated
  using (bucket_id = 'slips' and private.can_write_row('photos', name)) with check (bucket_id = 'slips' and private.can_write_row('photos', name));
create policy "slips photos delete" on storage.objects for delete to authenticated
  using (bucket_id = 'slips' and private.can_write_row('photos', name));

-- ---------- live updates and presence ----------
-- Row changes reach a device only if it can read the row (row-level security above).
do $$
declare t text;
begin
  foreach t in array array['config','roster','extras','heats','times','finish','slips','records','counter','years'] loop
    if not exists (select 1 from pg_publication_tables where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = t) then
      execute format('alter publication supabase_realtime add table public.%I', t);
    end if;
  end loop;
end $$;

-- The private "carnival" channel carries presence ("Already selected", the Recorder lock).
-- Only a device with a job can join it.
drop policy if exists "job can listen" on realtime.messages;
drop policy if exists "job can send" on realtime.messages;
create policy "job can listen" on realtime.messages for select to authenticated
  using (realtime.topic() = 'carnival' and private.my_role() is not null);
create policy "job can send" on realtime.messages for insert to authenticated
  with check (realtime.topic() = 'carnival' and private.my_role() is not null);
