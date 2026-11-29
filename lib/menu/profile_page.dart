import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          "Profil Pembuat",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: const [
                    CircleAvatar(
                      radius: 46,
                      backgroundColor: Colors.orangeAccent,
                      child: Icon(Icons.person, size: 54, color: Colors.white),
                    ),
                    SizedBox(height: 14),
                    Text(
                      "Nasya Mufida Taqwarina",
                      style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 4),
                    Text(
                      "XI PPLG 2 • No. Absen 33",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.orange,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "Siswi PPLG SMK Raden Umar Said Kudus yang tertarik pada pengembangan aplikasi mobile, front-end, dan desain antarmuka.",
                      style: TextStyle(fontSize: 13, color: Colors.black87, height: 1.4),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              elevation: 1,
              child: const Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.school, color: Colors.orange),
                    title: Text("Sekolah"),
                    subtitle: Text("SMK Raden Umar Said Kudus"),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.code, color: Colors.orange),
                    title: Text("Konsentrasi Keahlian"),
                    subtitle: Text("Pengembangan Perangkat Lunak dan Gim (PPLG)"),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.email_outlined, color: Colors.orange),
                    title: Text("Email"),
                    subtitle: Text("nasyamufida33@mail.com"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}