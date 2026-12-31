create table public.puntajes (
  id bigint generated always as identity primary key,
  nivel smallint not null check (nivel between 0 and 7),
  nombre text not null check (char_length(btrim(nombre)) between 1 and 12 and nombre !~ '[<>&"]'),
  puntos integer not null check (puntos > 0 and puntos % 10 = 0),
  creado timestamptz not null default now(),
  constraint puntos_posibles check (puntos <= (array[7200,8800,9600,10400,12000,12800,13600,90000])[nivel + 1])
);
create index puntajes_ranking on public.puntajes (nivel, puntos desc, creado);
create index puntajes_creado on public.puntajes (creado);
alter table public.puntajes enable row level security;
revoke all on public.puntajes from anon, authenticated;
grant select on public.puntajes to anon;
grant insert (nivel, nombre, puntos) on public.puntajes to anon;
create policy "todos ven el ranking" on public.puntajes for select to anon using (true);
create policy "todos suman puntajes" on public.puntajes for insert to anon with check (true);

create schema if not exists privado;
revoke all on schema privado from public, anon, authenticated;
create function privado.frenar_abuso() returns trigger language plpgsql security definer set search_path = '' as $$
begin
  if (select count(*) from public.puntajes where creado > now() - interval '1 minute') >= 60 then
    raise exception 'Demasiados puntajes, probá en un minuto';
  end if;
  return new;
end $$;
revoke all on function privado.frenar_abuso() from public, anon, authenticated;
create trigger frenar_abuso before insert on public.puntajes for each row execute function privado.frenar_abuso();
