import 'package:flutter/material.dart';
import 'package:pesanmakan/utils/warna.dart';

class CheckoutBar extends StatelessWidget {
  final int total;
  final VoidCallback onPay;

  const CheckoutBar({super.key, required this.total, required this.onPay});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Total:', style: TextStyle(color: Colors.grey.shade600)),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: onPay,
            child: Text(
              'Bayar  Rp.$total',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}