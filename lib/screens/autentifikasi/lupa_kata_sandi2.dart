import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:pesanmakan/utils/warna.dart';

class LupaKataSandi2 extends StatefulWidget {
  const LupaKataSandi2({super.key});

  @override
  State<LupaKataSandi2> createState() => _LupaKataSandi2State();
}

class _LupaKataSandi2State extends State<LupaKataSandi2> {
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        title: const Text('Lupa Kata Sandi'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: size.height),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: size.height * 0.05),

                  const Text(
                    'Kirim ulang\nemail',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Kode verifikasi dikirim ke email Anda.',
                    style: TextStyle(color: Colors.grey.shade600, height: 1.4),
                  ),

                  SizedBox(height: size.height * 0.05),

                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      hintText: 'Masukkan lagi email Anda',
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

                  SizedBox(
                    width: double.infinity,
                    height: size.height * 0.065,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () async {
                        final messenger = ScaffoldMessenger.of(context);

                        final email = _emailController.text.trim();
                        if (email.isEmpty) {
                          messenger.showSnackBar(
                            const SnackBar(
                              content: Text('Email tidak boleh kosong'),
                            ),
                          );
                          return;
                        }

                        try {
                          await FirebaseAuth.instance.sendPasswordResetEmail(
                            email: email,
                          );

                          messenger.showSnackBar(
                            const SnackBar(
                              content: Text('Email reset telah dikirim!'),
                            ),
                          );
                        } on FirebaseAuthException catch (e) {
                          messenger.showSnackBar(
                            SnackBar(
                              content: Text(e.message ?? 'Terjadi kesalahan'),
                            ),
                          );
                        }
                      },
                      child: const Text(
                        'KIRIM LAGI',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: size.height * 0.08),

                  Center(
                    child: Image.asset(
                      'assets/images/lupaKataSandi.png',
                      width: size.width * 0.6,
                      fit: BoxFit.contain,
                    ),
                  ),

                  SizedBox(height: size.height * 0.05),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}