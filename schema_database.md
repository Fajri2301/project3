# DATABASE_SCHEMA.md

# Database Standard

Database:
Supabase PostgreSQL

---

# users

Menyimpan data pengguna.

Columns:

id UUID PK

name VARCHAR

nik VARCHAR UNIQUE

phone VARCHAR

address TEXT

role VARCHAR

created_at TIMESTAMP

updated_at TIMESTAMP

Role:

citizen

staff

admin

super_admin

---

# services

Master layanan.

Columns:

id UUID PK

name VARCHAR

description TEXT

estimated_days INTEGER

icon VARCHAR

created_at TIMESTAMP

updated_at TIMESTAMP

Data Awal:

KTP

KK

SKTM

Akte Lahir

Akte Kematian

KIA

---

# service_requirements

Persyaratan layanan.

Columns:

id UUID PK

service_id UUID FK

requirement_name VARCHAR

is_required BOOLEAN

created_at TIMESTAMP

updated_at TIMESTAMP

---

# submissions

Pengajuan layanan.

Columns:

id UUID PK

submission_number VARCHAR UNIQUE

user_id UUID FK

service_id UUID FK

status VARCHAR

notes TEXT

qr_code TEXT

created_at TIMESTAMP

updated_at TIMESTAMP

---

# submission_checklists

Checklist user.

Columns:

id UUID PK

submission_id UUID FK

requirement_id UUID FK

is_checked BOOLEAN

created_at TIMESTAMP

---

# submission_logs

Riwayat status.

Columns:

id UUID PK

submission_id UUID FK

status VARCHAR

description TEXT

created_by UUID

created_at TIMESTAMP

Semua perubahan status wajib masuk tabel ini.

---

# schedules

Jadwal layanan.

Columns:

id UUID PK

submission_id UUID FK

schedule_date TIMESTAMP

purpose VARCHAR

queue_number VARCHAR

notes TEXT

created_at TIMESTAMP

updated_at TIMESTAMP

Purpose:

Penyerahan Dokumen

Pengambilan Dokumen

---

# complaints

Laporan masyarakat.

Columns:

id UUID PK

user_id UUID FK

report_number VARCHAR

category VARCHAR

title VARCHAR

description TEXT

photo_url TEXT

status VARCHAR

admin_response TEXT

created_at TIMESTAMP

updated_at TIMESTAMP

---

# complaint_logs

Tracking laporan.

Columns:

id UUID PK

complaint_id UUID FK

status VARCHAR

description TEXT

created_at TIMESTAMP

---

# post_categories

Kategori berita.

Columns:

id UUID PK

name VARCHAR

created_at TIMESTAMP

updated_at TIMESTAMP

---

# posts

Berita dan artikel.

Columns:

id UUID PK

admin_id UUID FK

category_id UUID FK

title VARCHAR

slug VARCHAR

content TEXT

thumbnail TEXT

status VARCHAR

published_at TIMESTAMP

created_at TIMESTAMP

updated_at TIMESTAMP

---

# notifications

Push notification.

Columns:

id UUID PK

user_id UUID FK

title VARCHAR

message TEXT

is_read BOOLEAN

created_at TIMESTAMP
