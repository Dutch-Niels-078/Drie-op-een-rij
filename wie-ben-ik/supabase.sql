-- Plak dit in Supabase: SQL Editor, daarna Run
create table briefjes (
  id bigint generated always as identity primary key,
  spel text not null check (length(spel) between 4 and 40),
  van text not null check (length(van) <= 30),
  tekst text not null check (length(tekst) <= 80),
  hint text check (length(hint) <= 120)
);
-- geen directe toegang; alleen via de functies hieronder, met de spelcode
alter table briefjes enable row level security;

create function voeg_toe(p_spel text, p_van text, p_tekst text, p_hint text) returns void
language sql security definer set search_path = public as
$$ insert into briefjes (spel, van, tekst, hint) values (p_spel, p_van, p_tekst, p_hint) $$;

create function lees(p_spel text) returns setof briefjes
language sql security definer set search_path = public as
$$ select * from briefjes where spel = p_spel $$;

create function wis(p_spel text) returns void
language sql security definer set search_path = public as
$$ delete from briefjes where spel = p_spel $$;
