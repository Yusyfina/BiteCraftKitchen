import 'package:flutter/material.dart';
import 'package:pesanmakan/utils/warna.dart';

class PromoWidget extends StatelessWidget {
  const PromoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 130, // 🔥 dari 150 → lebih ramping
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Kartu Promo
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16, // 🔥 dari 24 → 16
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22), // 🔥 sedikit lebih kecil
              gradient: LinearGradient(
                colors: [primaryColor, secondaryColor],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  'Penawaran Hari ini',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12, // 🔥 dari 14
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Gratis Kentang Goreng',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18, // 🔥 dari 22
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Minimal pemesanan Rp150K',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12, // 🔥 dari 14
                  ),
                ),
              ],
            ),
          ),

          // Gambar Kentang
          Positioned(
            right: -6,
            top: -20, // 🔥 lebih masuk
            child: Image.network(
              'https://raw.githubusercontent.com/Yusyfina/gambar-bitecraftkitchenflutter/main/kentang.png',
              width: 150, // 🔥 dari 160 → 120
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}