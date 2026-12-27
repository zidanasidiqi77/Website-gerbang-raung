PANDUAN AKTIVASI DASHBOARD PENGELOLA GERBANG RAUNG

1. Setelah file admin.html masuk ke branch main, Netlify akan menerbitkan halaman:
   https://gerbangraungg.netlify.app/admin.html
   (jika domain Netlify yang aktif berbeda, gunakan domain produksi yang sekarang).

2. Di Supabase, buka SQL Editor, tempel seluruh isi supabase-admin-setup.sql, lalu Run.
   SQL menyiapkan kebijakan baca katalog, akses tulis untuk akun login, dan bucket foto.

3. Buka Authentication > Users > Add user. Buat email dan password untuk pengelola.
   Jangan gunakan service_role key di halaman admin. Berikan akun ini hanya kepada pengelola resmi.

4. Buka /admin.html, masuk dengan akun tersebut. Pengelola dapat menambah, mengubah,
   mengaktifkan/menonaktifkan, menghapus konten, dan mengunggah foto.

5. Kategori yang didukung: wisata, tenda, alat, camp, kuliner, villa.
   Untuk konten baru, isi ID unik, nama, harga, deskripsi, dan minimal satu foto.
   Website mengambil data Supabase ketika halaman dimuat ulang.

PENTING KEAMANAN:
SQL awal memberi izin tulis kepada setiap akun Supabase Auth yang berhasil login.
Buat hanya satu akun pengelola atau minta pengembang membatasi kebijakan dengan allowlist
sebelum mengundang banyak pengguna. Jangan membagikan service_role key.
