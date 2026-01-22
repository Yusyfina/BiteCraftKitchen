import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pesanmakan/screens/autentifikasi/masuk.dart';
import 'package:pesanmakan/screens/pelanggan/riwayat_transaksi.dart';
import 'package:pesanmakan/screens/profil/tentang_kami.dart';
import 'package:pesanmakan/screens/admin/laporan_penjualan.dart';
import 'package:pesanmakan/utils/warna.dart';
import 'edit_profil.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      body: FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        future: FirebaseFirestore.instance.collection('akun').doc(uid).get(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text('Data akun tidak ditemukan'));
          }

          final data = snapshot.data!.data()!;
          final String nama = data['nama'] ?? 'User';
          final String role = data['role'] ?? 'pelanggan';
          final String? photoUrl = data['photoUrl'];

          return Column(
            children: [
              _header(context, nama, photoUrl),
              const SizedBox(height: 8),

              if (role == 'admin')
                _menuItem(
                  context,
                  icon: Icons.bar_chart,
                  title: 'Laporan Penjualan',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LaporanPenjualanPage(),
                      ),
                    );
                  },
                ),

              if (role == 'pelanggan') ...[
                _menuItem(
                  context,
                  icon: Icons.receipt_long,
                  title: 'Riwayat Transaksi',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const RiwayatTransaksiPage(),
                      ),
                    );
                  },
                ),
                _menuItem(
                  context,
                  icon: Icons.info_outline,
                  title: 'Tentang Kami',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TentangKamiPage(),
                      ),
                    );
                  },
                ),
              ],

              const Divider(),

              _menuItem(
                context,
                icon: Icons.logout,
                title: 'Keluar',
                isLogout: true,
                onTap: () async {
                  await FirebaseAuth.instance.signOut();
                  if (!context.mounted) return;
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const Masuk()),
                    (route) => false,
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _header(BuildContext context, String nama, String? photoUrl) {
    return Container(
      height: 140,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [secondaryColor, primaryColor]),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const EditProfilPage()),
              );
            },
            child: CircleAvatar(
              radius: 30,
              backgroundColor: Colors.white,
              backgroundImage: photoUrl != null && photoUrl.isNotEmpty
                  ? NetworkImage(photoUrl)
                  : null,
              child: photoUrl == null || photoUrl.isEmpty
                  ? const Icon(Icons.person, color: Colors.grey)
                  : null,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const EditProfilPage()),
                );
              },
              child: Text(
                nama,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isLogout = false,
  }) {
    return ListTile(
      leading: Icon(icon, color: isLogout ? Colors.red : null),
      title: Text(title, style: TextStyle(color: isLogout ? Colors.red : null)),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}