import 'package:flutter/material.dart';

class TentangContent extends StatelessWidget {
  const TentangContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Deskripsi utama
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'BiteCraft Kitchen adalah restoran modern yang '
            'memadukan cita rasa klasik dengan sentuhan kekinian. '
            'Kami menyajikan burger premium, steak berkualitas, '
            'pizza lezat, serta minuman classy dari bahan pilihan '
            'dan proses yang higienis.\n\n'
            'Dengan pelayanan ramah dan suasana elegan, kami '
            'menghadirkan pengalaman bersantap berkualitas '
            'untuk setiap momen spesial Anda.',
            textAlign: TextAlign.left,
            style: TextStyle(color: Colors.white, fontSize: 14, height: 1.7),
          ),
        ),

        const SizedBox(height: 24),

        _whiteInfoBox(
          'Kami hanya menggunakan bahan pilihan dan segar '
          'untuk memastikan setiap burger, steak, dan pizza '
          'memiliki rasa terbaik dan konsistensi di setiap sajian.',
        ),

        const SizedBox(height: 12),

        _whiteInfoBox(
          'Hidangan kami diracik oleh chef profesional '
          'berpengalaman, mengutamakan teknik memasak yang '
          'tepat untuk menghasilkan cita rasa yang berkelas.',
        ),

        const SizedBox(height: 12),

        _whiteInfoBox(
          'Kebersihan adalah prioritas utama kami. '
          'Dapur BiteCraft Kitchen selalu dijaga sesuai '
          'standar higienitas untuk menjamin kualitas '
          'dan keamanan makanan.',
        ),
      ],
    );
  }

  // Kotak putih (tetap sama, hanya dipindah)
  static Widget _whiteInfoBox(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            fontSize: 13,
            height: 1.6,
          ),
        ),
      ),
    );
  }
}