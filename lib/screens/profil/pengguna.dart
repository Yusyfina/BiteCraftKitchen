import 'dart:convert';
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
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('akun')
            .doc(uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!.data()!;
          final String nama = data['nama'] ?? 'User';
          final String role = data['role'] ?? 'pelanggan';
          final String? photoBase64 = data['photoBase64'];

          return Column(
            children: [
              _header(context, nama, photoBase64),

              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.08,
                      vertical: size.height * 0.02,
                    ),
                    child: Column(
                      children: [
                        if (role == 'admin')
                          _menuCard(
                            child: _menuItem(
                              context,
                              icon: Icons.bar_chart,
                              title: 'Laporan Penjualan',
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const LaporanPenjualanPage(),
                                  ),
                                );
                              },
                            ),
                          ),

                        if (role == 'pelanggan') ...[
                          _menuCard(
                            child: _menuItem(
                              context,
                              icon: Icons.receipt_long,
                              title: 'Riwayat Transaksi',
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const RiwayatTransaksiPage(),
                                  ),
                                );
                              },
                            ),
                          ),

                          const SizedBox(height: 2),

                          _menuCard(
                            child: _menuItem(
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
                          ),
                        ],

                        const SizedBox(height: 2),

                        _menuCard(
                          child: _menuItem(
                            context,
                            icon: Icons.logout,
                            title: 'Keluar',
                            isLogout: true,
                            onTap: () async {
                              await FirebaseAuth.instance.signOut();
                              if (!context.mounted) return;
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const Masuk(),
                                ),
                                (route) => false,
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _header(BuildContext context, String nama, String? photoBase64) {
    return Container(
      height: 150,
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
              radius: 34,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: photoBase64 != null && photoBase64.isNotEmpty
                  ? MemoryImage(base64Decode(photoBase64))
                  : null,
              child: photoBase64 == null || photoBase64.isEmpty
                  ? const Icon(Icons.person, size: 30, color: Colors.grey)
                  : null,
            ),
          ),
          const SizedBox(width: 16),
          Text(
            nama,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuCard({required Widget child}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }

  Widget _menuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isLogout = false,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: isLogout ? Colors.red : Colors.grey.shade700),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: isLogout ? Colors.red : Colors.black,
                ),
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}