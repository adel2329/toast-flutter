import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  void showToast() {
    Fluttertoast.showToast(
      msg: "Berhasil Connect!",
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 3,
    );
  }

  void showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Logout"),
          content: const Text("Yakin ingin logout?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Batal"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Fluttertoast.showToast(msg: "Logout berhasil");
              },
              child: const Text("Ya"),
            ),
          ],
        );
      },
    );
  }

  Widget buildExperience(String role, String place, String year) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: const Icon(Icons.work, color: Colors.blue),
        title: Text(role),
        subtitle: Text("$place • $year"),
      ),
    );
  }

  Widget buildSkill(String skill) {
    return Chip(
      label: Text(skill),
      backgroundColor: Colors.blue.shade50,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text("Profile"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => showLogoutDialog(context),
          )
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            // COVER + FOTO
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  height: 140,
                  width: double.infinity,
                  color: Colors.blue,
                ),
                Positioned(
                  bottom: -50,
                  child: CircleAvatar(
                    radius: 55,
                    backgroundImage: NetworkImage(
                        "https://i.pravatar.cc/150?img=5"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 60),

            // NAMA
            const Text(
              "Adelia Ananda",
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold),
            ),

            // HEADLINE
            Text(
              "Mobile Developer | Flutter Enthusiast",
              style: TextStyle(color: Colors.grey[700]),
            ),

            const SizedBox(height: 8),

            // INFO
            const Text(
              "📍 Indonesia • 500+ koneksi",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 12),

            // BIO
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Saya memiliki minat dalam pengembangan aplikasi mobile menggunakan Flutter. "
                "Berpengalaman sebagai guru, staff admin, dan crew outlet yang membentuk kemampuan komunikasi, "
                "manajemen, dan kerja tim yang baik.",
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 15),

            // BUTTON CONNECT
            ElevatedButton(
              onPressed: showToast,
              child: const Text("Connect"),
            ),

            const SizedBox(height: 20),

            // CONTENT
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Experience",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  buildExperience(
                      "Guru", "SMP Islam Al-ghozali", "juli 2024 - juni 2025"),
                  buildExperience(
                      "Staff tata usaha", "SMP Islam Al-ghozali", "januari 2025 - juni 2025"),
                  buildExperience(
                      "Crew Outlet", "Cobain Snack", "agustus 2025 - desember 2025"),

                  const SizedBox(height: 15),

                  const Text(
                    "Skills",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 8),

                  Wrap(
                    spacing: 10,
                    children: [
                      buildSkill("MS Word"),
                      buildSkill("Microsoft Office"),
                      buildSkill("Bahasa Inggris"),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}