create extension if not exists pgcrypto;
create table if not exists public.swims(
 id uuid primary key default gen_random_uuid(), source_swim_id text unique,
 swimmer_name text not null, age integer, gender text check(gender in('Boys','Girls') or gender is null),
 event_name text not null, course text not null check(course in('SCY','SCM','LCM')),
 swim_time text not null, swim_date date, club_name text, lsc_code text, season text, meet_name text,
 created_at timestamptz not null default now()
);
alter table public.swims enable row level security;
create policy "Public read rankings" on public.swims for select using(true);
-- Replace ADMIN_USER_UUID with the one administrator's Supabase Auth user UUID.
create policy "Admin insert only" on public.swims for insert to authenticated with check(auth.uid()='ADMIN_USER_UUID'::uuid);
create policy "Admin update only" on public.swims for update to authenticated using(auth.uid()='ADMIN_USER_UUID'::uuid) with check(auth.uid()='ADMIN_USER_UUID'::uuid);
create policy "Admin delete only" on public.swims for delete to authenticated using(auth.uid()='ADMIN_USER_UUID'::uuid);
create index if not exists swims_filter_idx on public.swims(event_name,course,gender,age,season);