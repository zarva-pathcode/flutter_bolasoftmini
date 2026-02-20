class Jadwal {
  final String id;
  final String judul;
  final DateTime tanggal;
  final String tipe; // "Latihan" atau "Turnamen"
  final String lokasi;
  final String deskripsi;

  Jadwal({
    required this.id,
    required this.judul,
    required this.tanggal,
    required this.tipe,
    required this.lokasi,
    required this.deskripsi,
  });
}