import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final Map<String, String>? userData;
  const ProfilePage({super.key, this.userData});

  @override
  Widget build(BuildContext context) {
    // LOGIKA KETIKA DATA BELUM DIISI SAMA SEKALI
    if (userData == null || userData!.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.person_off_rounded, size: 80, color: Colors.teal.shade300),
              ),
              const SizedBox(height: 24),
              Text(
                "Profil Belum Lengkap",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal.shade900),
              ),
              const SizedBox(height: 8),
              const Text(
                "Silakan isi data diri Anda\ndi Pertemuan 6 & 7 pada menu Beranda.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 16, height: 1.5),
              ),
            ],
          ),
        ),
      );
    }

    // JIKA DATA SUDAH ADA, TAMPILKAN PROFIL UTUH
    final data = userData!;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // --- HEADER: FOTO SAMPUL & FOTO PROFIL ---
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: [
                // FOTO SAMPUL (Cover Photo)
                ClipPath(
                  clipper: CustomHeaderClipper(),
                  child: Container(
                    height: 260,
                    width: double.infinity,
                    color: Colors.teal.shade800, // Background dasar cover jika gambar tidak muncul
                    child: Image.asset(
                      'assets/cover.jpg', // SESUAIKAN NAMA FILE COVER ANDA
                      fit: BoxFit.cover, // Gambar akan mengisi penuh area cover
                      errorBuilder: (context, error, stackTrace) {
                        // Jika gambar tidak ditemukan, tampilkan gradient teal default
                        return Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Colors.teal.shade800, Colors.teal.shade400],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                // FOTO PROFIL OVERLAPPING
                Positioned(
                  top: 180,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    // Gunakan ClipOval untuk membuat gambar menjadi lingkaran sempurna
                    child: ClipOval(
                      child: Image.asset(
                        'assets/profile.jpg', // SESUAIKAN NAMA FILE FOTO PROFIL ANDA
                        width: 130, // 2 kali radius asli
                        height: 130, // 2 kali radius asli
                        fit: BoxFit.cover, // Gambar dipotong agar mengisi lingkaran sempurna
                        errorBuilder: (context, error, stackTrace) {
                          // Jika gambar tidak ditemukan, tampilkan icon teal default
                          return Container(
                            width: 130,
                            height: 130,
                            decoration: const BoxDecoration(
                              color: Color(0xFFE0F2F1),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.person_rounded, size: 60, color: Colors.teal),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 85),

            // --- NAMA & STATUS ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Text(
                    data['nama'] ?? "Rizki Ikhwan Nurudin",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.teal.shade50,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      (data['status_mahasiswa'] ?? "Status Belum Diisi").toUpperCase(),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal.shade700,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // --- INFO AKADEMIK ---
            _buildSectionHeader(Icons.school_rounded, "Informasi Akademik"),
            _buildCardContainer(
              padding: const EdgeInsets.all(0),
              child: Column(
                children: [
                  _buildListTile(Icons.badge_rounded, "NIM", data['nim'] ?? "241011701070"),
                  _buildListTile(Icons.class_rounded, "Program Studi", data['kelas'] ?? "Sistem Informasi"),
                  _buildListTile(Icons.wc_rounded, "Jenis Kelamin", data['jenis_kelamin'] ?? "Belum Diisi (Pert 7)"),
                  _buildListTile(Icons.access_time_rounded, "Shift Kuliah", data['shift_kuliah'] ?? "Belum Diisi (Pert 7)", isLast: true),
                ],
              ),
            ),

            // --- KEAHLIAN / SKILLS ---
            _buildSectionHeader(Icons.star_rounded, "Keahlian (Skills)"),
            _buildCardContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Keahlian yang Dipilih:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.teal)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: _getSkillChips(data['skills'] ?? "Belum ada skill yang dipilih (Pert 6)"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  // =========================================
  // REUSABLE WIDGETS
  // =========================================

  Widget _buildSectionHeader(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(25, 10, 25, 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.teal.shade600),
          const SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardContainer({required Widget child, EdgeInsetsGeometry? padding}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(left: 20, right: 20, bottom: 25),
      padding: padding ?? const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 15,
            spreadRadius: 2,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildListTile(IconData icon, String label, String value, {bool isLast = false}) {
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 20, color: Colors.teal.shade700),
          ),
          title: Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          subtitle: Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black87)),
        ),
        if (!isLast) const Divider(height: 1, indent: 70, endIndent: 20, color: Color(0xFFF1F5F9)),
      ],
    );
  }

  List<Widget> _getSkillChips(String dataString) {
    final items = dataString.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    if (items.isEmpty) return [const Text("-")];
    
    return items.map((item) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.teal.shade50,
          borderRadius: BorderRadius.circular(30), 
          border: Border.all(color: Colors.teal.shade100),
        ),
        child: Text(
          item,
          style: TextStyle(
            color: Colors.teal.shade700,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }).toList();
  }
}

class CustomHeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 50);
    path.quadraticBezierTo(size.width / 2, size.height, size.width, size.height - 50);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}