import 'package:flutter/material.dart';
import 'package:pesanmakan/utils/warna.dart';

Widget addonImageErrorBuilder(
  BuildContext context,
  Object error,
  StackTrace? stackTrace,
) {
  return Icon(Icons.fastfood, color: primaryColor);
}

class AddonItem extends StatelessWidget {
  final String label;
  final String imageUrl;
  final int harga;
  final VoidCallback? onAdd;

  const AddonItem({
    super.key,
    required this.label,
    required this.imageUrl,
    required this.harga,
    this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: Colors.grey.shade200,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                  errorBuilder: addonImageErrorBuilder,
                ),
              ),
            ),
            Positioned(
              bottom: -2,
              right: -2,
              child: GestureDetector(
                onTap: onAdd,
                child: CircleAvatar(
                  radius: 10,
                  backgroundColor: buttonColor,
                  child: const Icon(Icons.add, size: 14, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
        const SizedBox(height: 2),
        Text(
          'Rp.$harga',
          style: const TextStyle(
            fontSize: 11,
            color: primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}