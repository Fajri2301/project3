# Panduan Konfigurasi Backend SiGuler

Dokumen ini berisi langkah-langkah untuk menyiapkan **Supabase** dan **Firebase** agar aplikasi SiGuler dapat berjalan dengan fungsionalitas penuh.

---

## 1. Konfigurasi Supabase

### A. Setup Tabel Database
Buka **SQL Editor** di dashboard Supabase Anda dan jalankan script berikut untuk membuat tabel dan sistem role:

```sql
-- 1. Tabel Users (Ekstensi dari Auth.users)
CREATE TABLE public.users (
  id UUID REFERENCES auth.users NOT NULL PRIMARY KEY,
  name TEXT NOT NULL,
  nik VARCHAR(16) UNIQUE NOT NULL,
  phone TEXT,
  address TEXT,
  role TEXT DEFAULT 'citizen' CHECK (role IN ('citizen', 'staff', 'admin', 'super_admin')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL
);

-- 2. Tabel Services (Master Layanan)
CREATE TABLE public.services (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT,
  estimated_days INTEGER DEFAULT 1,
  icon TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL
);

-- 3. Tabel Service Requirements
CREATE TABLE public.service_requirements (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  service_id UUID REFERENCES public.services(id) ON DELETE CASCADE,
  requirement_name TEXT NOT NULL,
  is_required BOOLEAN DEFAULT true,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL
);

-- 4. Tabel Submissions (Pengajuan)
CREATE TABLE public.submissions (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  submission_number TEXT UNIQUE NOT NULL,
  user_id UUID REFERENCES public.users(id),
  service_id UUID REFERENCES public.services(id),
  status TEXT DEFAULT 'DIAJUKAN',
  notes TEXT,
  qr_code TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL
);

-- Insert Data Awal Layanan
INSERT INTO public.services (name, description, estimated_days, icon) VALUES
('KTP', 'Pembuatan KTP Baru atau Perpanjangan', 3, 'badge'),
('KK', 'Penerbitan Kartu Keluarga', 3, 'people'),
('SKTM', 'Surat Keterangan Tidak Mampu', 1, 'description'),
('Akte Lahir', 'Penerbitan Akta Kelahiran', 5, 'child_care'),
('Akte Kematian', 'Penerbitan Akta Kematian', 3, 'sentiment_dissatisfied'),
('KIA', 'Kartu Identitas Anak', 3, 'assignment_ind');
```

### B. Setup Authentication & Triggers
Agar setiap user yang mendaftar otomatis masuk ke tabel `public.users`, jalankan script ini:

```sql
-- Trigger untuk otomatis insert ke public.users saat signup
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS trigger AS $$
BEGIN
  INSERT INTO public.users (id, name, nik, phone, address, role)
  VALUES (
    new.id, 
    new.raw_user_meta_data->>'name', 
    new.raw_user_meta_data->>'nik',
    new.raw_user_meta_data->>'phone',
    new.raw_user_meta_data->>'address',
    COALESCE(new.raw_user_meta_data->>'role', 'citizen')
  );
  RETURN new;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE PROCEDURE public.handle_new_user();
```

### C. Enable Google Auth Provider (Browser Based)
1. Buka dashboard Supabase Anda -> **Authentication** -> **Providers**.
2. Cari **Google** dan aktifkan (Enabled).
3. Masukkan **Client ID** dan **Client Secret** (tipe Web application) dari Google Cloud Console.
4. **PENTING:** Daftarkan Redirect URI di Dashboard Supabase -> **Authentication > URL Configuration**:
    - Tambahkan `io.supabase.siguler://login-callback/` ke dalam daftar **Redirect URIs**.

### D. Konfigurasi Google Cloud Console
1.  Buka [Google Cloud Console](https://console.cloud.google.com/).
2.  **Buat/Pilih Project:** Pastikan Anda berada di project yang sama dengan Firebase.
3.  **OAuth Consent Screen:**
    - Pergi ke **APIs & Services** > **OAuth consent screen**.
    - Pilih **External**.
    - Isi App Name (SiGuler) dan Email support.
    - Simpan hingga selesai.
4.  **Credentials:**
    - Pergi ke **APIs & Services** > **Credentials**.
    - Klik **+ Create Credentials** > **OAuth client ID**.
    - **Pilih Web application.**
    - Masukkan **Authorized redirect URIs** dengan URL yang ada di Dashboard Supabase (Authentication > Providers > Google > Redirect URI).
    - Klik Create. Simpan **Client ID** dan **Client Secret** untuk dimasukkan ke Supabase.

---

## 2. Konfigurasi Firebase (FCM)

Firebase hanya digunakan untuk **Push Notification**.

### A. Project Settings
1. Buka [Firebase Console](https://console.firebase.google.com/).
2. Tambahkan SHA-1 di **Project Settings > General**.
3. Pastikan `google-services.json` terbaru ada di `android/app/`.

### B. Cloud Messaging (FCM)
1. Aktifkan **Firebase Cloud Messaging API (V1)** di tab Cloud Messaging.

---

## 3. Ringkasan Roles (Hak Akses)

- **Citizen:** Hanya bisa melihat layanannya sendiri.
- **Staff/Admin:** Bisa memproses pengajuan.
- **Super Admin:** Mengelola data master.
