-- AI Wordle v1.1 — Cloud Progress
-- Run this once in Supabase Dashboard > SQL Editor.

create table if not exists public.ai_wordle_progress (
  user_id uuid primary key references auth.users(id) on delete cascade,
  state jsonb not null default '{"version":2,"challengeStates":{}}'::jsonb,
  state_version integer not null default 2,
  updated_at timestamptz not null default now()
);

alter table public.ai_wordle_progress enable row level security;

-- Least privilege: signed-out visitors cannot access the progress table.
revoke all on table public.ai_wordle_progress from anon, authenticated;
grant select, insert, update, delete on table public.ai_wordle_progress to authenticated;

-- Re-running this file is safe.
drop policy if exists "Users can read own AI Wordle progress" on public.ai_wordle_progress;
drop policy if exists "Users can insert own AI Wordle progress" on public.ai_wordle_progress;
drop policy if exists "Users can update own AI Wordle progress" on public.ai_wordle_progress;
drop policy if exists "Users can delete own AI Wordle progress" on public.ai_wordle_progress;

create policy "Users can read own AI Wordle progress"
on public.ai_wordle_progress
for select
to authenticated
using ((select auth.uid()) = user_id);

create policy "Users can insert own AI Wordle progress"
on public.ai_wordle_progress
for insert
to authenticated
with check ((select auth.uid()) = user_id);

create policy "Users can update own AI Wordle progress"
on public.ai_wordle_progress
for update
to authenticated
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);

create policy "Users can delete own AI Wordle progress"
on public.ai_wordle_progress
for delete
to authenticated
using ((select auth.uid()) = user_id);
