import 'package:flutter/material.dart';
import 'package:pesanmakan/utils/warna.dart';
import 'package:pesanmakan/widgets/homepage/kategori_menu.dart';
import 'package:pesanmakan/widgets/homepage/pencarian.dart';
import 'package:pesanmakan/widgets/homepage/produk_card.dart';
import 'package:pesanmakan/widgets/homepage/promo.dart';
import 'package:pesanmakan/services/produk.dart';
import 'package:pesanmakan/services/keranjang.dart';
import 'package:pesanmakan/models/produk.dart';
import 'package:pesanmakan/main_state.dart';
import 'detail_produk.dart';
import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedCategory = 'Semua';
  String searchQuery = '';

  final ProductService productService = ProductService();
  final CartService cartService = CartService();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.08,
              vertical: size.height * 0.02,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header untuk menu dan profil
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Menu',
                        style: TextStyle(
                          fontSize: size.width * 0.067,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        shape: BoxShape.circle,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          final mainState = context
                              .findAncestorStateOfType<MainPageState>();
                          if (mainState != null && mounted) {
                            mainState.setState(() {
                              mainState.selectedIndex = 3;
                            });
                          }
                        },
                        child:
                            StreamBuilder<
                              DocumentSnapshot<Map<String, dynamic>>
                            >(
                              stream: FirebaseFirestore.instance
                                  .collection('akun')
                                  .doc(FirebaseAuth.instance.currentUser!.uid)
                                  .snapshots(),
                              builder: (context, snapshot) {
                                String? photoBase64;

                                if (snapshot.hasData && snapshot.data!.exists) {
                                  photoBase64 = snapshot.data!
                                      .data()?['photoBase64'];
                                }

                                return CircleAvatar(
                                  radius: size.width * 0.08,
                                  backgroundColor: Colors.grey.shade200,
                                  backgroundImage:
                                      photoBase64 != null &&
                                          photoBase64.isNotEmpty
                                      ? MemoryImage(base64Decode(photoBase64))
                                      : null,
                                  child:
                                      photoBase64 == null || photoBase64.isEmpty
                                      ? Icon(
                                          Icons.person_outline,
                                          size: size.width * 0.06,
                                          color: primaryColor,
                                        )
                                      : null,
                                );
                              },
                            ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: size.height * 0.02),

                // Pencarian
                SearchBarWidget(
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                ),

                SizedBox(height: size.height * 0.03),

                // Kategori
                CategoryWidget(
                  selected: selectedCategory,
                  onCategorySelected: (value) {
                    setState(() {
                      selectedCategory = value;
                    });
                  },
                ),

                SizedBox(height: size.height * 0.0005),

                // Promosi
                Text(
                  'Promosi',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: size.width * 0.048,
                  ),
                ),

                SizedBox(height: size.height * 0.015),

                const PromoWidget(),

                SizedBox(height: size.height * 0.03),

                // Populer
                Text(
                  'Populer',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: size.width * 0.048,
                  ),
                ),

                SizedBox(height: size.height * 0.012),

                // Produk
                StreamBuilder<List<Product>>(
                  stream: productService.getProducts(
                    selectedCategory,
                    searchQuery,
                  ),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Padding(
                        padding: EdgeInsets.all(20),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    if (snapshot.hasError) {
                      return Padding(
                        padding: const EdgeInsets.all(20),
                        child: Center(child: Text('Error: ${snapshot.error}')),
                      );
                    }

                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const Padding(
                        padding: EdgeInsets.all(20),
                        child: Center(child: Text('Produk tidak tersedia')),
                      );
                    }

                    final products = snapshot.data!;

                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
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
                                builder: (_) =>
                                    DetailProdukPage(product: product),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}