# ZURA CREATE PANEL

Starter UI Next.js untuk deployment ke Vercel.

## Fitur awal
- Dashboard statistik dari catatan lokal browser.
- Navigasi Create Gmail, Riwayat, Manajemen Member, Pengaturan.
- Tombol menuju halaman pendaftaran resmi Google.
- Pencatatan status manual; tidak membuat akun Google otomatis.

## Jalankan lokal
1. Install Node.js LTS.
2. Ekstrak ZIP lalu jalankan `npm install`.
3. Jalankan `npm run dev`.
4. Buka http://localhost:3000.

## Deploy ke Vercel
1. Upload project ke repository GitHub.
2. Import repository tersebut di Vercel.
3. Framework akan terdeteksi sebagai Next.js; gunakan build command `npm run build`.
4. Deploy.

## Backend multi-user (langkah berikutnya)
1. Buat project Supabase.
2. Jalankan `supabase/schema.sql` di SQL Editor.
3. Isi environment variables berdasarkan `.env.example` di Vercel.
4. Implementasikan Supabase Auth, middleware proteksi halaman, dan pemeriksaan role di server sebelum membuka akses member/admin.

## Batasan penting
Google tidak menyediakan API publik untuk membuat akun Gmail konsumen secara massal. Aplikasi ini hanya mengarahkan pengguna ke alur pendaftaran resmi Google dan mencatat hasil secara manual. Jangan mengumpulkan password, OTP, recovery code, atau cookie Google. Jangan mengotomatisasi CAPTCHA, verifikasi nomor, atau mekanisme anti-abuse Google.

**Status:** starter UI/demo, belum siap produksi. Data riwayat saat ini hanya tersimpan sementara di state browser dan belum disimpan ke database.
