import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'laporan_penjualan.dart';
import 'package:pesanmakan/screens/autentifikasi/masuk.dart';
import 'package:pesanmakan/widgets/admin/admin_header.dart';
import 'package:pesanmakan/widgets/admin/admin_menu.dart';
import 'package:pesanmakan/screens/profil/edit_profil.dart';

class AdminHomePage extends StatelessWidget {
  const AdminHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      backgroundColor: Colors.white,
      body: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('akun')
            .doc(uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text('Data admin tidak ditemukan'));
          }

          final data = snapshot.data!.data()!;
          final nama = data['nama'] ?? 'Admin';
          final photoBase64 = data['photoBase64'];

          return Column(
            children: [
              AdminHeader(
                nama: nama,
                photoBase64: photoBase64,
                onEdit: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const EditProfilPage()),
                  );
                },
              ),

              const SizedBox(height: 16),
              AdminMenuItem(
                icon: Icons.bar_chart,
                title: 'Laporan',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LaporanPenjualanPage(),
                    ),
                  );
                },
              ),

              AdminMenuItem(
                icon: Icons.logout,
                title: 'Keluar',
                isLogout: true,
                onTap: () async {
                  await FirebaseAuth.instance.signOut();
                  if (context.mounted) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const Masuk()),
                      (route) => false,
                    );
                  }
                },
              ),
            ],
          );
        },
      ),
    );
  }
}