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
                    radius: size.width * 0.37,
                    backgroundColor: Colors.white,
                    child: Padding(
                      padding: EdgeInsets.all(size.width * 0.035),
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
                      fontFamily: 'Poppins',
                      fontSize: size.width * 0.090,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),

                  SizedBox(height: size.height * 0.04),

                  // Tombol mulai
                  SizedBox(
                    width: size.width * 0.45,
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
                          fontFamily: 'Poppins',
                          color: textColor,
                          fontSize: size.width * 0.05,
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