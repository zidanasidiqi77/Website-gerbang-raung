-- Jalankan sekali di Supabase SQL Editor.
-- Akun pengelola dibuat dari Authentication > Users > Add user.
-- Jangan pernah menaruh service_role key di website.

-- Kolom tambahan untuk mengatur urutan dan status konten (aman dijalankan berulang).
alter table public.tour
  add column if not exists is_active boolean not null default true,
  add column if not exists sort_order integer not null default 100,
  add column if not exists tag text,
  add column if not exists updated_at timestamptz not null default now();

-- Hak akses SQL + RLS: publik hanya membaca, akun login mengelola.
grant select on public.tour to anon, authenticated;
grant insert, update, delete on public.tour to authenticated;
alter table public.tour enable row level security;
drop policy if exists "Public can read tourism catalogue" on public.tour;
create policy "Public can read tourism catalogue"
  on public.tour for select to anon, authenticated using (true);

-- Hanya pengguna yang sudah login dapat mengelola katalog.
drop policy if exists "Authenticated managers can insert tourism items" on public.tour;
create policy "Authenticated managers can insert tourism items"
  on public.tour for insert to authenticated with check (true);
drop policy if exists "Authenticated managers can update tourism items" on public.tour;
create policy "Authenticated managers can update tourism items"
  on public.tour for update to authenticated using (true) with check (true);
drop policy if exists "Authenticated managers can delete tourism items" on public.tour;
create policy "Authenticated managers can delete tourism items"
  on public.tour for delete to authenticated using (true);

-- Bucket foto publik: siapa pun dapat melihat foto, hanya pengguna login dapat mengunggah/mengubah/menghapus.
insert into storage.buckets (id, name, public)
values ('tour-images', 'tour-images', true)
on conflict (id) do update set public = true;

drop policy if exists "Public can view tourism images" on storage.objects;
create policy "Public can view tourism images"
  on storage.objects for select to anon, authenticated
  using (bucket_id = 'tour-images');
drop policy if exists "Authenticated managers can upload tourism images" on storage.objects;
create policy "Authenticated managers can upload tourism images"
  on storage.objects for insert to authenticated
  with check (bucket_id = 'tour-images');
drop policy if exists "Authenticated managers can update tourism images" on storage.objects;
create policy "Authenticated managers can update tourism images"
  on storage.objects for update to authenticated
  using (bucket_id = 'tour-images') with check (bucket_id = 'tour-images');
drop policy if exists "Authenticated managers can delete tourism images" on storage.objects;
create policy "Authenticated managers can delete tourism images"
  on storage.objects for delete to authenticated
  using (bucket_id = 'tour-images');

-- Catatan: kebijakan ini mengizinkan semua user Authenticated. Untuk produksi,
-- buat tabel allowlist user admin dan batasi policy menggunakan user ID/email admin.
