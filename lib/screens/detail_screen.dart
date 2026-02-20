import 'package:flutter/material.dart';
import '../models/jadwal.dart';

class DetailJadwalScreen extends StatelessWidget {
  final Jadwal jadwal; // Menerima data jadwal yang diklik

  const DetailJadwalScreen({Key? key, required this.jadwal}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isTurnamen = jadwal.tipe == "Turnamen";

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Jadwal'),
        backgroundColor: isTurnamen ? Colors.orange : Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- HEADER IKON ---
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: isTurnamen ? Colors.orange.shade100 : Colors.green.shade100,
                child: Icon(
                  isTurnamen ? Icons.emoji_events : Icons.sports_soccer,
                  size: 60,
                  color: isTurnamen ? Colors.orange : Colors.green,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // --- INFO UTAMA ---
            Center(
              child: Text(
                jadwal.judul,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isTurnamen ? Colors.orange : Colors.green,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  jadwal.tipe.toUpperCase(),
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 32),
            const Divider(),

            // --- DETAIL LENGKAP ---
            ListTile(
              leading: const Icon(Icons.calendar_today, color: Colors.blue),
              title: const Text('Tanggal'),
              subtitle: Text(
                '${jadwal.tanggal.day}/${jadwal.tanggal.month}/${jadwal.tanggal.year}',
                style: const TextStyle(fontSize: 16, color: Colors.black87),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.location_on, color: Colors.red),
              title: const Text('Lokasi'),
              subtitle: Text(
                jadwal.lokasi,
                style: const TextStyle(fontSize: 16, color: Colors.black87),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.description, color: Colors.grey),
              title: const Text('Deskripsi'),
              subtitle: Text(
                jadwal.deskripsi,
                style: const TextStyle(fontSize: 16, color: Colors.black87),
              ),
            ),
          ],
        ),
      ),
    );
  }
}