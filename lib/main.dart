import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'home_view.dart';
import 'profile_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Mobile Programming',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // Data default agar halaman profil tidak kosong melompong
  final Map<String, String> _userData = {
    'nama': 'Rizki Ikhwan Nurudin',
    'nim': '241011701070',
    'kelas': 'Sistem Informasi',
    'lokasi': 'Tangerang',
  };

  // Fungsi untuk menerima data baru dari form Pertemuan 6 & 7
  void _updateProfileData(Map<String, String> newData) {
    setState(() {
      _userData.addAll(newData); // Menggabungkan data baru tanpa menghapus data lama
      _currentIndex = 1; // Otomatis pindah ke tab Profile (index 1) setelah simpan
    });
  }

  @override
  Widget build(BuildContext context) {
    // Melempar fungsi _updateProfileData ke HomeView
    final List<Widget> pages = [
      HomeView(onUpdateProfile: _updateProfileData), 
      ProfilePage(userData: _userData), 
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10),
          ],
        ),
        child: SalomonBottomBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          items: [
            SalomonBottomBarItem(
              icon: const Icon(Icons.home_rounded),
              title: const Text("Beranda"),
              selectedColor: Colors.indigo,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.person_rounded),
              title: const Text("Profile"),
              selectedColor: Colors.teal,
            ),
          ],
        ),
      ),
    );
  }
}