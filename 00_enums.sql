create schema if not exists public;

-- =========================================================
-- ENUMs
-- =========================================================

-- Type ENUM trip_status
do $$
begin
  if not exists (select 1 from pg_type t join pg_namespace n on n.oid = t.typnamespace
    where t.typname = 'trip_status' and n.nspname = 'public') then
    create type public.trip_status as enum ('Por Salir','En Viaje','Regresado','Cerrado','Anulado');
  end if;
end$$;

-- Type ENUM payment_method
do $$
begin
  if not exists (select 1 from pg_type t join pg_namespace n on n.oid = t.typnamespace
    where t.typname = 'payment_method' and n.nspname = 'public') then
    create type public.payment_method as enum ('Cuenta Corriente','Tarjeta','Efectivo');
  end if;
end$$;

-- Type ENUM client_status
do $$
begin
  if not exists (select 1 from pg_type where typname = 'client_status') then
    create type public.client_status as enum ('Active', 'Inactive', 'New');
  end if;
end$$;

-- Type ENUM driver_status
do $$
begin
  if not exists (select 1 from pg_type where typname = 'driver_status') then
    create type public.driver_status as enum ('Active', 'Inactive', 'New');
  end if;
end$$;

-- Type ENUM english_level (nivel de inglés del chofer)
do $$
begin
  if not exists (select 1 from pg_type where typname = 'english_level') then
    create type public.english_level as enum ('No', 'Basic', 'Bilingual');
  end if;
end$$;

-- Type ENUM vehicle_category
do $$
begin
  if not exists (select 1 from pg_type where typname = 'vehicle_category') then
    create type public.vehicle_category as enum ('Executive','Luxury','Vipcar','Suv','Minivan','Van15','Van19','Minibus','Bus','Armored');
  end if;
end$$;

-- Type ENUM currency_type (moneda)
do $$
begin
  if not exists (select 1 from pg_type t join pg_namespace n on n.oid = t.typnamespace
    where t.typname = 'currency_type' and n.nspname = 'public') then
    create type public.currency_type as enum ('ARS', 'USD');
  end if;
end$$;

-- Type ENUM list_status
do $$
begin
  if not exists (select 1 from pg_type where typname = 'list_status') then
    create type public.list_status as enum ('Vigente','Vencida');
  end if;
end$$;

-- Type ENUM provider_status
do $$
begin
  if not exists (select 1 from pg_type where typname = 'provider_status') then
    create type public.provider_status as enum ('Active', 'New', 'Inactive');
  end if;
end$$;

-- Type ENUM document_type
do $$
begin
  if not exists (select 1 from pg_type where typname = 'document_type') then
    create type public.document_type as enum ('DNI', 'CUIT', 'PASAPORTE');
  end if;
end$$;

-- Type ENUM service_unit
do $$
begin
  if not exists (select 1 from pg_type where typname = 'service_unit') then
    create type public.service_unit as enum ('Unit','Km','Hour');
  end if;
end$$;

-- Type ENUM vehicle_status
do $$
begin
  if not exists (select 1 from pg_type where typname = 'vehicle_status') then
    create type public.vehicle_status as enum ('Active', 'New', 'Inactive');
  end if;
end$$;
