-- Run once in Supabase Dashboard > SQL Editor.
create table if not exists public.customers (
 id uuid primary key default gen_random_uuid(), owner_id uuid not null references auth.users(id) on delete cascade,
 name text not null, phone text, created_at timestamptz not null default now()
);
create table if not exists public.khata_entries (
 id uuid primary key default gen_random_uuid(), owner_id uuid not null references auth.users(id) on delete cascade,
 customer_id uuid not null references public.customers(id) on delete cascade,
 entry_type text not null check (entry_type in ('credit','payment')), amount numeric(12,2) not null check (amount > 0),
 entry_date date not null default current_date, due_date date, note text, created_at timestamptz not null default now()
);
alter table public.customers enable row level security;
alter table public.khata_entries enable row level security;
create policy "shop owners manage own customers" on public.customers for all to authenticated using (owner_id = (select auth.uid())) with check (owner_id = (select auth.uid()));
create policy "shop owners manage own entries" on public.khata_entries for all to authenticated using (owner_id = (select auth.uid())) with check (owner_id = (select auth.uid()));
grant select, insert, update on public.customers to authenticated;
grant select, insert on public.khata_entries to authenticated;
