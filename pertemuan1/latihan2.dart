import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: LatihanWidgetDashboard(),
  ));
}

class LatihanWidgetDashboard extends StatelessWidget {
  const LatihanWidgetDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Eksperimen Widget Dasar'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Grup Latihan Mandiri',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            
            // --- LATIHAN 1: Text & Styling ---
            const Text('Latihan 1: Text & Styling', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.grey.shade100,
              width: double.infinity,
              child: const Column(
                children: [
                  Text(
                    'Hello Flutter!',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                      letterSpacing: 2, // Eksperimen mandiri tambahan
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Ini teks biasa dengan ukuran kecil',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // --- LATIHAN 2: Container & Decoration ---
            const Text('Latihan 2: Container & Decoration', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
            const SizedBox(height: 8),
            Center(
              child: Container(
                width: 200,
                height: 200,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.black, width: 4), // Eksperimen border
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    'Box',
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // --- LATIHAN 3: Row & Column ---
            const Text('Latihan 3: Row & Column', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.grey.shade100,
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Baris di bawah ini menggunakan Row:'),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Bisa diganti .start, .center, .end sesuai tabel modul
                    children: [
                      _Kotak(color: Colors.red),
                      _Kotak(color: Colors.green),
                      _Kotak(color: Colors.blue),
                    ],
                  ),
                  SizedBox(height: 16),
                  Text('Column = vertikal ↕'),
                  Text('Row = horizontal ↔'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Teks penanda untuk bottom bar di bawah
            const Center(
              child: Text('Lihat hasil Latihan 4 (Icon & Bottom Bar) di bawah 👇'),
            ),
          ],
        ),
      ),
      
      // --- LATIHAN 4: Icon & Bottom Bar Mock-up ---
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        color: Colors.grey.shade100,
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(Icons.home, size: 32, color: Colors.blue),
            Icon(Icons.receipt_long, size: 32, color: Colors.grey),
            Icon(Icons.leaderboard, size: 32, color: Colors.grey),
            Icon(Icons.settings, size: 32, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

// Widget komponen pembantu untuk Latihan 3
class _Kotak extends StatelessWidget {
  final Color color;
  const _Kotak({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(width: 60, height: 60, color: color);
  }
}