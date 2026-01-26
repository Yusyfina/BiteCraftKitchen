import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pesanmakan/utils/warna.dart';
import 'package:pesanmakan/navigasi/app_routes.dart';

class Masuk extends StatefulWidget {
  const Masuk({super.key});

  @override
  State<Masuk> createState() => _MasukState();
}

class _MasukState extends State<Masuk> {
  final email = TextEditingController();
  final password = TextEditingController();

  Future<void> login() async {
    if (email.text.isEmpty || password.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email dan Password wajib diisi')),
      );
      return;
    }

    try {
      // Login
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.text.trim(),
        password: password.text.trim(),
      );

      // Cek dan simpan data akun di Firestore jika belum ada
      final user = FirebaseAuth.instance.currentUser!;
      final docRef = FirebaseFirestore.instance
          .collection('akun')
          .doc(user.uid);

      final doc = await docRef.get();

      if (!doc.exists) {
        await docRef.set({
          'nama': user.email?.split('@').first ?? 'User',
          'email': user.email,
          'role': 'pelanggan', // default
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      if (!mounted) return;
      Navigator.pushReplacementNamed(context, AppRoutes.gate);
    } on FirebaseAuthException catch (e) {
      String pesan = 'Email atau Password Anda salah';

      if (e.code == 'user-not-found') {
        pesan = 'Email tidak terdaftar';
      } else if (e.code == 'wrong-password') {
        pesan = 'Password salah';
      } else if (e.code == 'invalid-email') {
        pesan = 'Format email tidak valid';
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(pesan)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: SafeArea(
          child: AppBar(
            elevation: 0,
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            centerTitle: true,
            title: const Text('Masuk'),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            Text(
              'Selamat Datang\nBiteCraft Kitchen',
              style: TextStyle(
                fontSize: MediaQuery.of(context).size.width * 0.07,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Masukkan email Anda untuk masuk.\n'
              'Selamat menikmati makanan Anda :)',
              style: TextStyle(
                color: Colors.grey.shade600,
                height: 1.4,
                fontSize: MediaQuery.of(context).size.width * 0.028,
              ),
            ),

            const SizedBox(height: 32),

            TextField(
              controller: email,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                hintText: 'Email',
                floatingLabelStyle: TextStyle(color: primaryColor),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: primaryColor, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: const Color.fromARGB(255, 54, 13, 13),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: password,
              obscureText: true,
              decoration: InputDecoration(
                hintText: 'Password',
                floatingLabelStyle: TextStyle(color: primaryColor),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: primaryColor, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Center(
              child: TextButton(
                onPressed: () => Navigator.pushNamed(context, '/forgot'),
                child: const Text(
                  'Lupa Password?',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: login,
                child: const Text(
                  'MASUK',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Tidak punya Akun? '),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/register'),
                    child: Text(
                      'Buat Akun Baru',
                      style: TextStyle(
                        color: textColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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