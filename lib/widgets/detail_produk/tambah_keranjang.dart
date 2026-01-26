import 'package:flutter/material.dart';
import 'package:pesanmakan/models/produk.dart';
import 'package:pesanmakan/services/keranjang.dart';
import 'package:pesanmakan/utils/warna.dart';
import 'package:pesanmakan/main_state.dart';

class AddToCartButton extends StatelessWidget {
  final Product product;
  final CartService cartService;
  final ScaffoldMessengerState messenger;

  const AddToCartButton({
    super.key,
    required this.product,
    required this.cartService,
    required this.messenger,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: () async {
          final mainState = context.findAncestorStateOfType<MainPageState>();

          await cartService.addToCart(product);

          if (mainState != null && mainState.mounted) {
            mainState.goToCart();
          }

          messenger.showSnackBar(
            SnackBar(
              content: RichText(
                text: TextSpan(
                  style: const TextStyle(color: Colors.white),
                  children: [
                    TextSpan(
                      text: product.nama,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const TextSpan(text: ' ditambahkan ke keranjang'),
                  ],
                ),
              ),
            ),
          );
        },

        child: const Text(
          'Tambah Keranjang',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}