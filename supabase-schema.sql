-- ─────────────────────────────────────────────────────────────────────────
-- TransAtlantic Transport — Supabase schema
-- Run this in your Supabase project:  Dashboard → SQL Editor → New query →
-- paste → Run.
-- ─────────────────────────────────────────────────────────────────────────

-- 1. The waitlist table
create table if not exists public.waitlist (
  id          bigint generated always as identity primary key,
  email       text not null,
  signup_type text not null check (signup_type in ('passenger', 'operator')),
  created_at  timestamptz not null default now(),
  unique (email, signup_type)
);

-- 2. Turn on Row Level Security (required for anon access to be controlled)
alter table public.waitlist enable row level security;

-- 3. Allow anonymous visitors to INSERT (sign up) — but nothing else.
--    No SELECT/UPDATE/DELETE policy means the public CANNOT read or change
--    the list. You view signups from the Supabase dashboard (Table Editor).
drop policy if exists "Anyone can join the waitlist" on public.waitlist;
create policy "Anyone can join the waitlist"
  on public.waitlist
  for insert
  to anon
  with check (true);
