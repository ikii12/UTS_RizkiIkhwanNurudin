import 'package:flutter/material.dart';
import 'detail_view.dart';

class HomeView extends StatelessWidget {
  final Function(Map<String, String>) onUpdateProfile;

  const HomeView({super.key, required this.onUpdateProfile});

  final List<Map<String, String>> dataPertemuan = const [
    {'title': 'Pertemuan 1', 'materi': 'Pengenalan Android'},
    {'title': 'Pertemuan 2', 'materi': 'Widget dan Button'},
    {'title': 'Pertemuan 3', 'materi': 'Activity & Intent'},
    {'title': 'Pertemuan 4', 'materi': 'Toast & Alert'},
    {'title': 'Pertemuan 5', 'materi': 'List View'},
    {'title': 'Pertemuan 6', 'materi': 'Checkbox (Isi Skills)'},
    {'title': 'Pertemuan 7', 'materi': 'Radio Button (Isi Gender)'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Materi', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        itemCount: dataPertemuan.length,
        itemBuilder: (context, index) {
          final item = dataPertemuan[index];
          return Card(
            elevation: 0,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
              side: BorderSide(color: Colors.grey.shade200),
            ),
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.indigo.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.book_rounded, color: Colors.indigo),
              ),
              title: Text(item['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(item['materi']!),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () {
                // LOGIKA NAVIGASI BERDASARKAN PERTEMUAN
                if (index == 5) {
                  // Jika Pertemuan 6 (Index 5) -> Buka form Checkbox
                  Navigator.push(context, MaterialPageRoute(builder: (_) => Pertemuan6View(onSubmit: onUpdateProfile)));
                } else if (index == 6) {
                  // Jika Pertemuan 7 (Index 6) -> Buka form Radio Button
                  Navigator.push(context, MaterialPageRoute(builder: (_) => Pertemuan7View(onSubmit: onUpdateProfile)));
                } else {
                  // Pertemuan lainnya -> Buka DetailView biasa
                  Navigator.push(context, MaterialPageRoute(builder: (_) => DetailView(title: item['title']!, materi: item['materi']!)));
                }
              },
            ),
          );
        },
      ),
    );
  }
}

// ==========================================================
// FORM PERTEMUAN 6: CHECKBOX
// ==========================================================
class Pertemuan6View extends StatefulWidget {
  final Function(Map<String, String>) onSubmit;
  const Pertemuan6View({super.key, required this.onSubmit});

  @override
  State<Pertemuan6View> createState() => _Pertemuan6ViewState();
}

class _Pertemuan6ViewState extends State<Pertemuan6View> {
  bool _skillFlutter = false;
  bool _skillPython = false;
  bool _skillCyber = false;
  bool _statusAktif = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pertemuan 6 (Checkbox)'), backgroundColor: Colors.indigo, foregroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Pilih Keahlian (Bisa lebih dari satu):", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            CheckboxListTile(
              title: const Text("Flutter Development"),
              value: _skillFlutter,
              onChanged: (val) => setState(() => _skillFlutter = val!),
            ),
            CheckboxListTile(
              title: const Text("Python / Computer Vision"),
              value: _skillPython,
              onChanged: (val) => setState(() => _skillPython = val!),
            ),
            CheckboxListTile(
              title: const Text("Cybersecurity / OSINT"),
              value: _skillCyber,
              onChanged: (val) => setState(() => _skillCyber = val!),
            ),
            const Divider(height: 30),
            const Text("Status Mahasiswa:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            CheckboxListTile(
              title: const Text("Mahasiswa Aktif"),
              value: _statusAktif,
              onChanged: (val) => setState(() => _statusAktif = val!),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
                onPressed: () {
                  List<String> skills = [];
                  if (_skillFlutter) skills.add("Flutter");
                  if (_skillPython) skills.add("Python");
                  if (_skillCyber) skills.add("Cybersecurity");

                  widget.onSubmit({
                    'skills': skills.join(', '),
                    'status_mahasiswa': _statusAktif ? "Mahasiswa Aktif" : "Non-Aktif",
                  });
                  Navigator.pop(context); // Tutup halaman form
                },
                child: const Text("Simpan Data Skills", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ==========================================================
// FORM PERTEMUAN 7: RADIO BUTTON
// ==========================================================
class Pertemuan7View extends StatefulWidget {
  final Function(Map<String, String>) onSubmit;
  const Pertemuan7View({super.key, required this.onSubmit});

  @override
  State<Pertemuan7View> createState() => _Pertemuan7ViewState();
}

class _Pertemuan7ViewState extends State<Pertemuan7View> {
  String _jenisKelamin = 'Laki-laki';
  String _shiftKuliah = 'Reguler';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pertemuan 7 (Radio Button)'), backgroundColor: Colors.indigo, foregroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Pilih Jenis Kelamin (Hanya bisa satu):", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            RadioListTile<String>(
              title: const Text('Laki-laki'),
              value: 'Laki-laki',
              groupValue: _jenisKelamin,
              onChanged: (val) => setState(() => _jenisKelamin = val!),
            ),
            RadioListTile<String>(
              title: const Text('Perempuan'),
              value: 'Perempuan',
              groupValue: _jenisKelamin,
              onChanged: (val) => setState(() => _jenisKelamin = val!),
            ),
            const Divider(height: 30),
            const Text("Pilih Shift Kuliah:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            RadioListTile<String>(
              title: const Text('Reguler (Pagi/Siang)'),
              value: 'Reguler',
              groupValue: _shiftKuliah,
              onChanged: (val) => setState(() => _shiftKuliah = val!),
            ),
            RadioListTile<String>(
              title: const Text('Shift / Malam'),
              value: 'Shift',
              groupValue: _shiftKuliah,
              onChanged: (val) => setState(() => _shiftKuliah = val!),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
                onPressed: () {
                  widget.onSubmit({
                    'jenis_kelamin': _jenisKelamin,
                    'shift_kuliah': _shiftKuliah,
                  });
                  Navigator.pop(context); // Tutup halaman form
                },
                child: const Text("Simpan Data Profile", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            )
          ],
        ),
      ),
    );
  }
}