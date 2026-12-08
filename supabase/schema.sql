-- Run this once in Supabase: SQL Editor > New query.
create table if not exists public.expense_transactions (
  id text primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  payload jsonb not null,
  updated_at timestamptz not null default now()
);

-- Supports projects created with the earlier UUID-only version of this table.
alter table public.expense_transactions alter column id type text using id::text;

alter table public.expense_transactions enable row level security;

drop policy if exists "Users manage only their own transactions" on public.expense_transactions;
create policy "Users manage only their own transactions"
on public.expense_transactions
for all
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create table if not exists public.user_app_data (
  user_id uuid not null references auth.users(id) on delete cascade,
  data_key text not null check (data_key in ('habits', 'todos')),
  payload jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, data_key)
);

alter table public.user_app_data enable row level security;

drop policy if exists "Users manage only their own app data" on public.user_app_data;
create policy "Users manage only their own app data"
on public.user_app_data
for all
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);
