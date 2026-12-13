-- Run once in Supabase (SQL Editor) before saving your first XAF entry.
alter table public.transactions
  add column if not exists cur text not null default 'EUR' check (cur in ('EUR','XAF')),
  add column if not exists xaf numeric(14,2);
