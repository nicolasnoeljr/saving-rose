-- ==========================================
-- Saving Rose — Supabase High Scores Setup
-- ==========================================

-- 1. Create the high_scores table
create table if not exists public.high_scores (
  id bigint generated always as identity primary key,
  player_name text not null,
  score integer not null,
  created_at timestamptz not null default now(),

  -- Name: 1 to 20 characters after trimming spaces
  constraint player_name_length
    check (char_length(trim(player_name)) between 1 and 20),
  -- Score: 0 to 100,000 points (higher is better)
  constraint score_range
    check (score between 0 and 100000)
);

-- 2. Enable Row Level Security (RLS)
alter table public.high_scores enable row level security;

-- 3. Lock down permissions, then allow only select and insert
revoke all on table public.high_scores from anon, authenticated;
grant select on table public.high_scores to anon, authenticated;
grant insert (player_name, score) on table public.high_scores to anon, authenticated;

-- 4. Policy: anyone can read high scores
drop policy if exists "Anyone can read high scores" on public.high_scores;
create policy "Anyone can read high scores"
on public.high_scores
for select
to anon, authenticated
using ( true );

-- 5. Policy: anyone can add a high score (table constraints still apply)
drop policy if exists "Anyone can add a high score" on public.high_scores;
create policy "Anyone can add a high score"
on public.high_scores
for insert
to anon, authenticated
with check ( true );
