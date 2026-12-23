create table if not exists public.scores(
  id uuid, week date, name text not null, secret uuid not null,
  secs int not null default 0, primary key(id, week));
alter table public.scores enable row level security;

create or replace function public.submit_score(p_id uuid,p_secret uuid,p_name text,p_week date,p_secs int)
returns void language plpgsql security definer set search_path=public as $$
begin
  if p_week < current_date-8 or p_week > current_date+1 or extract(isodow from p_week)<>1
     or length(trim(p_name))=0 then raise exception 'bad request'; end if;
  if exists(select 1 from scores where id=p_id and secret<>p_secret) then raise exception 'not yours'; end if;
  insert into scores(id,week,name,secret,secs)
  values(p_id,p_week,left(trim(p_name),20),p_secret,greatest(0,least(p_secs,7*16*3600)))
  on conflict(id,week) do update set name=excluded.name, secs=excluded.secs;
end $$;

create or replace function public.get_board(p_id uuid,p_week date)
returns table(name text,secs bigint,me boolean) language sql security definer set search_path=public as $$
  select (array_agg(s.name order by s.week desc))[1], sum(s.secs), s.id=p_id
  from scores s where p_week is null or s.week=p_week
  group by s.id order by 2 desc limit 50 $$;

create or replace function public.remove_score(p_id uuid,p_secret uuid)
returns void language sql security definer set search_path=public as $$
  delete from scores where id=p_id and secret=p_secret $$;

grant execute on function public.submit_score, public.get_board, public.remove_score to anon;
