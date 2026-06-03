# README_AI.md

# SiGuler - Sistem Informasi Pelayanan Kecamatan Gunung Kaler

## Deskripsi Project

SiGuler adalah aplikasi pelayanan administrasi Kecamatan Gunung Kaler berbasis Flutter yang digunakan oleh masyarakat dan petugas kecamatan dalam satu aplikasi mobile.

Tujuan utama aplikasi adalah:

* Digitalisasi proses pelayanan administrasi.
* Mengurangi antrean manual.
* Memberikan transparansi status pengajuan.
* Mempermudah komunikasi antara masyarakat dan kecamatan.
* Menyediakan sistem tracking pengajuan secara realtime.

Aplikasi ini BUKAN aplikasi upload dokumen.

Masyarakat tidak mengirim file dokumen ke sistem.

Masyarakat hanya melakukan checklist kesiapan dokumen yang nantinya akan diverifikasi secara fisik saat datang ke kantor kecamatan.

---

# Teknologi

## Frontend

Flutter

## State Management

Riverpod

## Routing

Go Router

## Local Storage

Hive

## Backend

Supabase

Digunakan untuk:

* Authentication
* PostgreSQL Database
* Realtime
* Storage ringan untuk aset aplikasi
* Row Level Security

## Firebase

Digunakan hanya untuk:

* Firebase Cloud Messaging (Push Notification)

Firebase tidak digunakan sebagai database.

---

# Konsep Aplikasi

Aplikasi memiliki satu codebase Flutter.

Role ditentukan setelah login.

Role:

* citizen
* staff
* admin
* super_admin

Setiap role memiliki dashboard berbeda.

---

# Jenis Layanan

1. KTP
2. KK
3. SKTM
4. Akte Lahir
5. Akte Kematian
6. KIA

---

# Konsep Pengajuan

Aplikasi tidak menerima upload dokumen.

Aplikasi hanya melakukan:

1. Edukasi persyaratan.
2. Checklist persyaratan.
3. Pendaftaran layanan.
4. Penjadwalan kedatangan.
5. Tracking status.
6. Notifikasi.

Dokumen asli tetap dibawa saat datang ke kantor kecamatan.

---

# Alur Pengguna

## Step 1

User memilih layanan.

Contoh:

KTP

---

## Step 2

User membaca:

* Deskripsi layanan
* Estimasi waktu
* Persyaratan

---

## Step 3

User melakukan checklist.

Contoh:

[✓] KK tersedia

[✓] Surat Pengantar Desa tersedia

[✓] Akte Kelahiran tersedia

Jika belum lengkap:

Tombol Ajukan disabled.

Jika semua lengkap:

Tombol Ajukan aktif.

---

## Step 4

User klik Ajukan Sekarang.

Sistem membuat nomor pengajuan.

Contoh:

KTP-2026-000001

Status awal:

DIAJUKAN

---

## Step 5

Sistem menampilkan halaman Bukti Pengajuan.

Informasi:

* Nomor Pengajuan
* Nama Pemohon
* Jenis Layanan
* Tanggal Pengajuan
* Status
* QR Code
* Catatan

Halaman ini berfungsi sebagai invoice digital.

---

## Step 6

Admin melakukan verifikasi.

Status berubah menjadi:

MENUNGGU_VERIFIKASI

atau

TERVERIFIKASI

---

## Step 7

Admin menentukan jadwal kedatangan.

Data:

* Tanggal
* Jam
* Nomor Antrean
* Catatan

---

## Step 8

User menerima notifikasi.

Isi notifikasi:

* Jadwal
* Nomor antrean
* Catatan
* Instruksi membawa dokumen asli

---

## Step 9

User datang ke kantor kecamatan.

Admin menerima dokumen fisik.

Status:

DOKUMEN_DITERIMA

---

## Step 10

Proses internal kecamatan.

Status:

SEDANG_DIPROSES

---

## Step 11

Dokumen selesai.

Status:

SIAP_DIAMBIL

---

## Step 12

User mengambil dokumen.

Status:

SELESAI

---

# Status Pengajuan

Enum SubmissionStatus

DIAJUKAN

MENUNGGU_VERIFIKASI

TERVERIFIKASI

JADWAL_PENYERAHAN_DOKUMEN

DOKUMEN_DITERIMA

SEDANG_DIPROSES

BERMASALAH

SIAP_DIAMBIL

SELESAI

DITOLAK

---

# Tracking Timeline

Semua perubahan status wajib dicatat.

Contoh:

Diajukan
↓
Terverifikasi
↓
Jadwal Penyerahan
↓
Dokumen Diterima
↓
Sedang Diproses
↓
Siap Diambil
↓
Selesai

---

# Modul Lapor Pak Camat

Fitur pengaduan masyarakat.

Field:

* Kategori
* Judul
* Deskripsi
* Foto (opsional)

Status:

DIKIRIM
DITERIMA
DITINJAU
DITINDAKLANJUTI
SELESAI
DITOLAK

Setiap perubahan status wajib masuk log.

---

# Modul Berita

Konten:

* Berita kegiatan
* Pengumuman
* Informasi pelayanan
* Artikel edukasi

Status:

DRAFT
PUBLISHED
ARCHIVED

---

# Struktur Database

## users

id UUID PK

name

nik

phone

address

role

created_at

updated_at

---

## services

id UUID PK

name

description

estimated_days

icon

created_at

updated_at

---

## service_requirements

id UUID PK

service_id UUID FK

requirement_name

is_required

created_at

updated_at

---

## submissions

id UUID PK

submission_number UNIQUE

user_id UUID FK

service_id UUID FK

status

notes

qr_code

created_at

updated_at

---

## submission_checklists

id UUID PK

submission_id UUID FK

requirement_id UUID FK

is_checked

created_at

---

## submission_logs

id UUID PK

submission_id UUID FK

status

description

created_by

created_at

---

## schedules

id UUID PK

submission_id UUID FK

schedule_date

purpose

queue_number

notes

created_at

updated_at

---

## complaints

id UUID PK

user_id UUID FK

report_number

category

title

description

photo_url

status

admin_response

created_at

updated_at

---

## complaint_logs

id UUID PK

complaint_id UUID FK

status

description

created_at

---

## post_categories

id UUID PK

name

created_at

updated_at

---

## posts

id UUID PK

admin_id UUID FK

category_id UUID FK

title

slug

content

thumbnail

status

published_at

created_at

updated_at

---

## notifications

id UUID PK

user_id UUID FK

title

message

is_read

created_at

---

# Struktur Folder Flutter

lib/

core/

config/

constants/

theme/

services/

features/

auth/

home/

services/

submissions/

tracking/

complaints/

news/

notifications/

profile/

admin/

shared/

widgets/

models/

providers/

repositories/

---

# Design System

Tema:

Modern Government App

Karakteristik:

* Dominan hijau mint
* Putih bersih
* Rounded 20px
* Soft shadow
* Glassmorphism ringan
* Mudah digunakan masyarakat awam

---

# Aturan Untuk AI Developer

1. Gunakan Clean Architecture.
2. Gunakan Riverpod.
3. Gunakan Repository Pattern.
4. Gunakan Null Safety.
5. Gunakan Supabase sebagai source of truth.
6. Jangan membuat fitur upload dokumen.
7. Jangan mengubah struktur database tanpa alasan kuat.
8. Semua perubahan status wajib masuk tracking log.
9. Semua fitur harus mendukung role citizen, staff, admin, dan super_admin.
10. Sebelum membuat UI, buat model, repository, service, dan provider terlebih dahulu.
