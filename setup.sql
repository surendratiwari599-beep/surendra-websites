-- Surendra Digital Solutions: run this in Supabase SQL Editor.
-- Adds the fields used by the website enquiry form and enables public INSERT only.
create table if not exists public.leads (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  business_name text,
  phone text,
  email text,
  service text,
  message text,
  status text not null default 'New' check (status in ('New','Interested','Follow-up','Converted','Not Interested')),
  source text,
  notes text,
  created_at timestamptz not null default now()
);

alter table public.leads add column if not exists business_name text;
alter table public.leads add column if not exists service text;
alter table public.leads add column if not exists message text;
alter table public.leads enable row level security;

-- Remove older policy names so this script can safely be run again.
drop policy if exists "authenticated users can read leads" on public.leads;
drop policy if exists "authenticated users can insert leads" on public.leads;
drop policy if exists "authenticated users can update leads" on public.leads;
drop policy if exists "authenticated users can delete leads" on public.leads;
drop policy if exists "public can submit website enquiries" on public.leads;

-- Visitors may submit a lead, but cannot read, edit or delete lead records.
create policy "public can submit website enquiries"
on public.leads for insert to anon, authenticated
with check (
  name is not null
  and length(trim(name)) between 1 and 100
  and (email is null or length(email) <= 200)
  and (phone is null or length(phone) <= 25)
);

-- Admin dashboard requires Supabase Auth. Keep public sign-ups disabled
-- and create only trusted admin users in Authentication > Users.
create policy "authenticated users can read leads"
on public.leads for select to authenticated using (true);
create policy "authenticated users can insert leads"
on public.leads for insert to authenticated with check (true);
create policy "authenticated users can update leads"
on public.leads for update to authenticated using (true) with check (true);
create policy "authenticated users can delete leads"
on public.leads for delete to authenticated using (true);

grant usage on schema public to anon, authenticated;
grant insert on public.leads to anon, authenticated;
grant select, insert, update, delete on public.leads to authenticated;
