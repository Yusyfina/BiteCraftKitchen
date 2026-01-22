import 'package:flutter/material.dart';
import 'package:pesanmakan/models/produk.dart';
import 'package:pesanmakan/services/keranjang.dart';
import 'package:pesanmakan/widgets/detail_produk/header.dart';
import 'package:pesanmakan/widgets/detail_produk/informasi_produk.dart';
import 'package:pesanmakan/widgets/detail_produk/tambah_list.dart';
import 'package:pesanmakan/widgets/detail_produk/tambah_keranjang.dart';

class DetailProdukPage extends StatefulWidget {
  final Product product;

  const DetailProdukPage({super.key, required this.product});

  @override
  State<DetailProdukPage> createState() => _DetailProdukPageState();
}

class _DetailProdukPageState extends State<DetailProdukPage> {
  @override
  Widget build(BuildContext context) {
    final CartService cartService = CartService();
    final messenger = ScaffoldMessenger.of(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            ProductHeader(product: widget.product),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProductInfo(product: widget.product),

                    const SizedBox(height: 20),

                    AddonList(
                      product: widget.product,
                      cartService: cartService,
                      messenger: messenger,
                    ),

                    const Spacer(),

                    AddToCartButton(
                      product: widget.product,
                      cartService: cartService,
                      messenger: messenger,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}