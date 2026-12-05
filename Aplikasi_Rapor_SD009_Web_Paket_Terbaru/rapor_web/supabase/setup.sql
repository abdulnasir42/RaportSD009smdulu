-- Aplikasi Rapor SD Negeri 009 Samarinda Ulu
-- Jalankan seluruh skrip ini melalui Supabase Dashboard > SQL Editor.
-- Data rapor hanya dapat dibaca/diubah akun yang sudah disetujui.

create table if not exists public.rapor_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text not null,
  full_name text not null default '',
  role text not null default 'staff' check (role in ('admin', 'staff')),
  approved boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create or replace function public.rapor_handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.rapor_profiles (id, email, full_name, role, approved)
  values (
    new.id,
    coalesce(new.email, ''),
    coalesce(new.raw_user_meta_data ->> 'full_name', ''),
    'staff',
    false
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists rapor_on_auth_user_created on auth.users;
create trigger rapor_on_auth_user_created
after insert on auth.users
for each row execute procedure public.rapor_handle_new_user();

create or replace function public.rapor_is_approved()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.rapor_profiles p
    where p.id = (select auth.uid()) and p.approved = true
  );
$$;

create or replace function public.rapor_is_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.rapor_profiles p
    where p.id = (select auth.uid())
      and p.approved = true
      and p.role = 'admin'
  );
$$;

revoke all on function public.rapor_is_approved() from public, anon;
revoke all on function public.rapor_is_admin() from public, anon;
grant execute on function public.rapor_is_approved() to authenticated;
grant execute on function public.rapor_is_admin() to authenticated;

alter table public.rapor_profiles enable row level security;
revoke all on public.rapor_profiles from anon;
grant select, update on public.rapor_profiles to authenticated;

drop policy if exists "rapor profile read self or admin" on public.rapor_profiles;
create policy "rapor profile read self or admin"
on public.rapor_profiles for select to authenticated
using (id = (select auth.uid()) or (select public.rapor_is_admin()));

drop policy if exists "rapor admins update profiles" on public.rapor_profiles;
create policy "rapor admins update profiles"
on public.rapor_profiles for update to authenticated
using ((select public.rapor_is_admin()))
with check (
  (select public.rapor_is_admin())
  and role in ('admin', 'staff')
);

create table if not exists public.rapor_cloud_state (
  id text primary key check (id = 'sd009'),
  payload jsonb,
  revision bigint not null default 0,
  updated_by uuid references auth.users(id) on delete set null,
  updated_at timestamptz not null default now()
);

insert into public.rapor_cloud_state (id, payload, revision)
values ('sd009', null, 0)
on conflict (id) do nothing;

alter table public.rapor_cloud_state enable row level security;
revoke all on public.rapor_cloud_state from anon, authenticated;
grant select on public.rapor_cloud_state to authenticated;

drop policy if exists "approved users read school report data" on public.rapor_cloud_state;
create policy "approved users read school report data"
on public.rapor_cloud_state for select to authenticated
using ((select public.rapor_is_approved()));

create or replace function public.save_rapor_cloud_state(
  p_payload jsonb,
  p_expected_revision bigint
)
returns bigint
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_revision bigint;
begin
  if not public.rapor_is_approved() then
    raise exception 'ACCOUNT_NOT_APPROVED';
  end if;
  if p_payload is null or jsonb_typeof(p_payload) <> 'object' then
    raise exception 'INVALID_RAPOR_PAYLOAD';
  end if;

  select revision into v_revision
  from public.rapor_cloud_state
  where id = 'sd009'
  for update;

  if not found then
    if coalesce(p_expected_revision, -1) <> 0 then
      raise exception 'SYNC_CONFLICT';
    end if;
    insert into public.rapor_cloud_state (id, payload, revision, updated_by, updated_at)
    values ('sd009', p_payload, 1, (select auth.uid()), now());
    return 1;
  end if;

  if v_revision <> p_expected_revision then
    raise exception 'SYNC_CONFLICT';
  end if;

  update public.rapor_cloud_state
  set payload = p_payload,
      revision = v_revision + 1,
      updated_by = (select auth.uid()),
      updated_at = now()
  where id = 'sd009';

  return v_revision + 1;
end;
$$;

revoke all on function public.save_rapor_cloud_state(jsonb, bigint) from public, anon;
grant execute on function public.save_rapor_cloud_state(jsonb, bigint) to authenticated;

-- Aktifkan siaran perubahan database untuk sinkronisasi langsung.
do $$
begin
  if not exists (
    select 1
    from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'rapor_cloud_state'
  ) then
    alter publication supabase_realtime add table public.rapor_cloud_state;
  end if;
end $$;

-- LANGKAH PENTING: setelah akun admin pertama mendaftar,
-- ganti email di bawah dengan email admin sekolah lalu jalankan query ini:
-- update public.rapor_profiles
-- set role = 'admin', approved = true
-- where lower(email) = lower('admin@sekolah.id');
