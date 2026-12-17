-- FazMoz MZ — executar no Supabase SQL Editor (projeto existente oztzipuidkwetrpswihq)
create table if not exists public.fm_profiles(id uuid primary key references auth.users(id) on delete cascade, role text check(role in('cliente','profissional','empresa','admin')) default 'cliente', name text, phone text, city text, hood text, verified boolean default false, suspended boolean default false, created_at timestamptz default now());
create table if not exists public.fm_categories(id serial primary key, name text unique, icon text, active boolean default true, sort int default 0);
create table if not exists public.fm_requests(id uuid primary key default gen_random_uuid(), client uuid references auth.users(id), category text, description text, city text, hood text, urgency text, budget numeric, status text default 'A aguardar propostas', created_at timestamptz default now());
create table if not exists public.fm_proposals(id uuid primary key default gen_random_uuid(), request_id uuid references public.fm_requests(id) on delete cascade, professional uuid references auth.users(id), price numeric check(price>0), days int, message text, created_at timestamptz default now());
create table if not exists public.fm_hires(id uuid primary key default gen_random_uuid(), request_id uuid references public.fm_requests(id), proposal_id uuid references public.fm_proposals(id), status text default 'Contratação confirmada', created_at timestamptz default now());
create table if not exists public.fm_reviews(id uuid primary key default gen_random_uuid(), hire_id uuid unique references public.fm_hires(id), client uuid references auth.users(id), stars int check(stars between 1 and 5), comment text, created_at timestamptz default now());
create table if not exists public.fm_payments(id uuid primary key default gen_random_uuid(), hire_id uuid references public.fm_hires(id), method text check(method in('mpesa','emola','transferencia','direto')), amount numeric, commission numeric, status text default 'pendente', provider_ref text, created_at timestamptz default now());
create table if not exists public.fm_settings(key text primary key, value text);
insert into public.fm_settings values('commission_pct','10') on conflict(key) do nothing;
alter table public.fm_profiles enable row level security; alter table public.fm_requests enable row level security;
alter table public.fm_proposals enable row level security; alter table public.fm_reviews enable row level security;
create policy fm_p on public.fm_profiles for all using(auth.uid()=id) with check(auth.uid()=id);
create policy fm_r_read on public.fm_requests for select using(true);
create policy fm_r_write on public.fm_requests for insert with check(auth.uid()=client);
create policy fm_pr_read on public.fm_proposals for select using(true);
create policy fm_pr_write on public.fm_proposals for insert with check(auth.uid()=professional);
create policy fm_rev_read on public.fm_reviews for select using(true);
-- Reviews: inserir só via função que valida contratação concluída (implementar RPC antes de abrir insert público)
