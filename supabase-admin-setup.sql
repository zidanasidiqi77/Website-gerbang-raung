-- Jalankan sekali di Supabase SQL Editor.
-- Buat akun pengelola terlebih dahulu melalui Authentication > Users > Add user.
-- Setelah akun dibuat, salin UUID user dan masukkan ke bagian INSERT di bawah.

alter table public.tour
  add column if not exists is_active boolean not null default true,
  add column if not exists sort_order integer not null default 100,
  add column if not exists tag text,
  add column if not exists updated_at timestamptz not null default now();

grant select on public.tour to anon, authenticated;
grant insert, update, delete on public.tour to authenticated;
alter table public.tour enable row level security;

drop policy if exists "Public can read tourism catalogue" on public.tour;
create policy "Public can read tourism catalogue"
  on public.tour for select to anon, authenticated using (true);

create table if not exists public.tour_admins (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);
alter table public.tour_admins enable row level security;
grant select on public.tour_admins to authenticated;
drop policy if exists "Managers can view own admin membership" on public.tour_admins;
create policy "Managers can view own admin membership"
  on public.tour_admins for select to authenticated using (user_id = auth.uid());

-- GANTI UUID_DI_SINI dengan UUID akun pengelola dari Authentication > Users.
-- Jalankan baris INSERT setelah akun pengelola dibuat.
-- insert into public.tour_admins (user_id) values ('UUID_DI_SINI');

drop policy if exists "Authenticated managers can insert tourism items" on public.tour;
create policy "Authenticated managers can insert tourism items"
  on public.tour for insert to authenticated
  with check (exists (select 1 from public.tour_admins a where a.user_id = auth.uid()));
drop policy if exists "Authenticated managers can update tourism items" on public.tour;
create policy "Authenticated managers can update tourism items"
  on public.tour for update to authenticated
  using (exists (select 1 from public.tour_admins a where a.user_id = auth.uid()))
  with check (exists (select 1 from public.tour_admins a where a.user_id = auth.uid()));
drop policy if exists "Authenticated managers can delete tourism items" on public.tour;
create policy "Authenticated managers can delete tourism items"
  on public.tour for delete to authenticated
  using (exists (select 1 from public.tour_admins a where a.user_id = auth.uid()));

insert into storage.buckets (id, name, public)
values ('tour-images', 'tour-images', true)
on conflict (id) do update set public = true;

drop policy if exists "Public can view tourism images" on storage.objects;
create policy "Public can view tourism images"
  on storage.objects for select to anon, authenticated using (bucket_id = 'tour-images');
drop policy if exists "Authenticated managers can upload tourism images" on storage.objects;
create policy "Authenticated managers can upload tourism images"
  on storage.objects for insert to authenticated
  with check (bucket_id = 'tour-images' and exists (select 1 from public.tour_admins a where a.user_id = auth.uid()));
drop policy if exists "Authenticated managers can update tourism images" on storage.objects;
create policy "Authenticated managers can update tourism images"
  on storage.objects for update to authenticated
  using (bucket_id = 'tour-images' and exists (select 1 from public.tour_admins a where a.user_id = auth.uid()))
  with check (bucket_id = 'tour-images' and exists (select 1 from public.tour_admins a where a.user_id = auth.uid()));
drop policy if exists "Authenticated managers can delete tourism images" on storage.objects;
create policy "Authenticated managers can delete tourism images"
  on storage.objects for delete to authenticated
  using (bucket_id = 'tour-images' and exists (select 1 from public.tour_admins a where a.user_id = auth.uid()));
