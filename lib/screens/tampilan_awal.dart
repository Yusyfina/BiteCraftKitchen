import 'package:flutter/material.dart';
import 'package:pesanmakan/utils/warna.dart';
import 'package:pesanmakan/navigasi/app_routes.dart';

class TampilanAwal extends StatelessWidget {
  const TampilanAwal({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [secondaryColor, primaryColor],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: size.height),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: size.height * 0.08),

                  // Gambar
                  CircleAvatar(
                    radius: size.width * 0.25,
                    backgroundColor: Colors.white,
                    child: Padding(
                      padding: EdgeInsets.all(size.width * 0.03),
                      child: Image.asset(
                        'assets/images/splashscreen.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  SizedBox(height: size.height * 0.06),

                  // Teks
                  Text(
                    'Nikmati\nMakananmu',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: size.width * 0.07,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  SizedBox(height: size.height * 0.06),

                  // Tombol mulai
                  SizedBox(
                    width: size.width * 0.7,
                    height: size.height * 0.06,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        // Langsung ke halaman gate kontrol akses buat navigasi
                        Navigator.pushReplacementNamed(context, AppRoutes.gate);
                      },
                      child: Text(
                        'Mulai',
                        style: TextStyle(
                          color: textColor,
                          fontSize: size.width * 0.045,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: size.height * 0.1),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}