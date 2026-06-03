class AppRoles {
  static const String citizen = 'citizen';
  static const String staff = 'staff';
  static const String admin = 'admin';
  static const String superAdmin = 'super_admin';
}

class SubmissionStatus {
  static const String diajukan = 'DIAJUKAN';
  static const String menungguVerifikasi = 'MENUNGGU_VERIFIKASI';
  static const String terverifikasi = 'TERVERIFIKASI';
  static const String jadwalPenyerahan = 'JADWAL_PENYERAHAN_DOKUMEN';
  static const String dokumenDiterima = 'DOKUMEN_DITERIMA';
  static const String sedangDiproses = 'SEDANG_DIPROSES';
  static const String bermasalah = 'BERMASALAH';
  static const String siapDiambil = 'SIAP_DIAMBIL';
  static const String selesai = 'SELESAI';
  static const String ditolak = 'DITOLAK';
}
