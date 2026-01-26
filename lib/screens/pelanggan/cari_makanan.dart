import 'package:flutter/material.dart';
import 'package:pesanmakan/widgets/homepage/pencarian.dart';
import 'package:pesanmakan/widgets/homepage/produk_card.dart';
import 'package:pesanmakan/services/produk.dart';
import 'package:pesanmakan/services/keranjang.dart';
import 'package:pesanmakan/models/produk.dart';
import 'package:pesanmakan/screens/pelanggan/home_page.dart';
import 'package:pesanmakan/screens/pelanggan/detail_produk.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final ProductService productService = ProductService();
  final CartService cartService = CartService();

  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        leadingWidth: 40,
        elevation: 0,
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const HomePage()),
              (route) => false,
            );
          },
        ),
        title: Padding(
          padding: const EdgeInsets.only(left: 4, right: 16),
          child: SizedBox(
            width: 340,
            child: SearchBarWidget(
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),
        ),
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: size.width * 0.08,
          vertical: size.height * 0.02,
        ),
        child: StreamBuilder<List<Product>>(
          stream: productService.getProducts('Semua', searchQuery),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text('Produk tidak ditemukan'));
            }

            final products = snapshot.data!;

            return GridView.builder(
              padding: const EdgeInsets.only(top: 2),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 0.80,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailProdukPage(product: product),
                      ),
                    );
                  },
                  child: ProductCard(
                    name: product.nama,
                    price: product.harga,
                    imageUrl: product.imageUrl,
                    onAdd: () async {
                      final messenger = ScaffoldMessenger.of(context);

                      await cartService.addToCart(product);

                      if (!mounted) return;

                      messenger.showSnackBar(
                        SnackBar(
                          content: Text(
                            '${product.nama} ditambahkan ke keranjang',
                          ),
                          duration: const Duration(milliseconds: 700),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}