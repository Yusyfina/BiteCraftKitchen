import 'package:flutter/material.dart';

class TentangHeader extends StatelessWidget {
  const TentangHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(28),
            bottomRight: Radius.circular(28),
          ),
          child: Image.network(
            'https://raw.githubusercontent.com/Yusyfina/gambar-bitecraftkitchenflutter/main/tentang_kami.png',
            height: 260,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        SafeArea(
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        Positioned(
          bottom: 24,
          left: 0,
          right: 0,
          child: Center(
            child: Text(
              'Tentang Kami',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
                shadows: [Shadow(blurRadius: 8, color: Colors.black54)],
              ),
            ),
          ),
        ),
      ],
    );
  }
}