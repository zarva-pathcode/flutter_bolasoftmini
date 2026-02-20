import 'package:flutter/material.dart';
import '../models/siswa.dart';
import '../models/jadwal.dart';

class AppProvider with ChangeNotifier {
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  Siswa? _currentUser;
  Siswa? get currentUser => _currentUser;

  final Siswa _mockSiswa = Siswa(
    id: "S001",
    nama: "Bintang Fadilah",
    foto: "https://cdn-icons-png.flaticon.com/512/168/168724.png", 
    klub: "Bolasoft Academy",
    posisi: "Gelandang Serang",
    umur: 15,
  );

  final List<Jadwal> _jadwalList = [
    Jadwal(
      id: "J01",
      judul: "Latihan Fisik & Taktik",
      tanggal: DateTime.now().add(const Duration(days: 1)), 
      tipe: "Latihan",
      lokasi: "Lapangan Utama Bolasoft",
      deskripsi: "Fokus pada ketahanan fisik dan transisi menyerang ke bertahan.",
    ),
    Jadwal(
      id: "J02",
      judul: "Turnamen Muda Cup 2026",
      tanggal: DateTime.now().add(const Duration(days: 5)),
      tipe: "Turnamen",
      lokasi: "Stadion Mini Kota",
      deskripsi: "Pertandingan penyisihan grup melawan FC Garuda. Harap datang 1 jam lebih awal.",
    ),
  ];

  List<Jadwal> get jadwalList => _jadwalList;

  Future<bool> login(String username, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    if (username == "bintang" && password == "1234") {
      _isLoggedIn = true;
      _currentUser = _mockSiswa;
      notifyListeners(); 
      return true;
    }
    return false;
  }

  void logout() {
    _isLoggedIn = false;
    _currentUser = null;
    notifyListeners();
  }
}