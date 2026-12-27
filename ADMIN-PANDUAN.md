PANDUAN AKTIVASI DASHBOARD PENGELOLA GERBANG RAUNG

DASHBOARD
Setelah deploy Netlify selesai, buka:
https://gerbangraungg.netlify.app/admin.html
Jika domain produksi berbeda, gunakan domain Netlify yang saat ini dipakai + /admin.html.

AKTIVASI SUPABASE
1. Buat akun pengelola: Supabase > Authentication > Users > Add user.
   Catat UUID user tersebut (kolom ID).
2. Buka file supabase-admin-setup.sql, salin seluruh SQL ke Supabase > SQL Editor, lalu Run.
3. Di SQL Editor, jalankan perintah INSERT yang ada di komentar file SQL setelah mengganti UUID_DI_SINI dengan UUID akun pengelola. Contoh:
   insert into public.tour_admins (user_id) values ('UUID-AKUN-PENGELOLA');
4. Pastikan akun pengelola sudah terdaftar di public.tour_admins. Hanya user yang terdaftar di tabel ini yang dapat mengubah katalog dan mengunggah foto.
5. Login di /admin.html menggunakan email dan password akun tadi.

FITUR DASHBOARD
- Tambah, edit, dan hapus konten.
- Atur kategori, nama, harga, deskripsi, label, urutan, dan status aktif.
- Masukkan beberapa URL foto atau unggah foto ke bucket tour-images.
- Atur paket/varian harga dalam format JSON, misalnya:
  [["Air Terjun",10000],["Rafting",150000]]
- Untuk pilihan tambahan per varian:
  [["Teh",85000,["Panas","Es"]]]
- Atur nomor WhatsApp tujuan bila berbeda dari nomor default website.
- Untuk konten kuliner, opsi seperti level pedas dapat dimasukkan pada kolom Opsi.

KEAMANAN
- Jangan pernah menaruh service_role key di halaman website.
- Jangan bagikan akun pengelola ke pihak yang tidak berwenang.
- Jangan aktifkan pendaftaran publik bila tidak diperlukan.
- Foto yang diunggah ke dashboard akan disimpan di Supabase Storage bucket tour-images.

CATATAN MIGRASI KATALOG
Website tetap mempertahankan katalog bawaan sebagai fallback. Agar seluruh item lama dapat diedit dari dashboard, data katalog bawaan perlu dimigrasikan ke tabel public.tour. Jangan menghapus katalog bawaan sebelum seluruh data lama sudah muncul dan diverifikasi di dashboard.
