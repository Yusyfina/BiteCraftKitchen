import 'package:flutter/material.dart';
import 'package:pesanmakan/utils/warna.dart';

class SummarySection extends StatelessWidget {
  final int subtotal;
  final int biayaLayanan;

  const SummarySection({
    super.key,
    required this.subtotal,
    required this.biayaLayanan,
  });

  @override
  Widget build(BuildContext context) {
    return _section(
      child: Column(
        children: [
          _priceRow('Total Pesanan', subtotal),
          _priceRow('Biaya Layanan', biayaLayanan),
        ],
      ),
    );
  }

  Widget _priceRow(String label, int value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            'Rp.$value',
            style: const TextStyle(
              color: primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

Widget _section({required Widget child}) {
  return Container(
    width: double.infinity, // ⬅️ penting agar memanjang
    margin: const EdgeInsets.symmetric(vertical: 6),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.grey.shade200,
      borderRadius: BorderRadius.circular(12),
    ),
    child: child,
  );
}