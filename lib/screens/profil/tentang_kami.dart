import 'package:flutter/material.dart';
import 'package:pesanmakan/widgets/tentang_kami/header.dart';
import 'package:pesanmakan/widgets/tentang_kami/deskripsi.dart';

class TentangKamiPage extends StatelessWidget {
  const TentangKamiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7A3E2E),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            TentangHeader(),

            SizedBox(height: 20),

            TentangContent(),

            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}