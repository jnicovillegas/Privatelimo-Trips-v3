-- =========================================================
-- EXTENSIONS
-- =========================================================
-- Para búsquedas rápidas por LIKE (trigramas)
create extension if not exists pg_trgm;

-- =========================================================
-- FUNCTIONS
-- =========================================================
-- Función set_updated_at()
create or replace function public.set_updated_at()
returns trigger
language plpgsql
security definer
set search_path = public, auth
as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

-- Función set_created_by_updated_by()
create or replace function public.set_created_by_updated_by()
returns trigger
language plpgsql
security definer
set search_path = public, auth
as $$
begin
  if tg_op = 'INSERT' then
    if new.created_by is null then
      new.created_by := auth.uid(); --asigna el usuario actual
    end if;
    new.updated_by := auth.uid();
  elsif tg_op = 'UPDATE' then
    new.created_by := old.created_by; -- Blindar created_by para que nunca cambie
    new.updated_by := auth.uid();
  end if;
  return new;
end;
$$;


