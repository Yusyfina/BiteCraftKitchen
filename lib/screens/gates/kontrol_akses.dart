import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pesanmakan/screens/autentifikasi/masuk.dart';
import 'package:pesanmakan/screens/admin/admin_homepage.dart';
import 'package:pesanmakan/screens/main_state.dart';

class KontrolAkses extends StatelessWidget {
  const KontrolAkses({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, authSnapshot) {
        // untuk menunggu proses autentikasi
        if (authSnapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Kalo gaada user yang login, tampilkan halaman masuk
        final user = authSnapshot.data;
        if (user == null) {
          return const Masuk();
        }

        // Jika ada user yang login jadi cek rolenya
        return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
          future: FirebaseFirestore.instance
              .collection('akun')
              .doc(user.uid)
              .get(),
          builder: (context, roleSnapshot) {
            if (roleSnapshot.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }

            if (!roleSnapshot.hasData || !roleSnapshot.data!.exists) {
              FirebaseFirestore.instance.collection('akun').doc(user.uid).set({
                'nama': user.email?.split('@').first ?? 'User',
                'email': user.email,
                'role': 'pelanggan',
                'createdAt': FieldValue.serverTimestamp(),
              });

              return MainPage();
            }

            final data = roleSnapshot.data!.data()!;

            // Untuk amankan rolenya
            final String role = (data['role'] ?? 'pelanggan')
                .toString()
                .trim()
                .toLowerCase();

            debugPrint('LOGIN SEBAGAI ROLE: $role');

            // Admin
            if (role == 'admin') {
              return const AdminHomePage();
            }

            // Pelanggan
            return MainPage();
          },
        );
      },
    );
  }
}