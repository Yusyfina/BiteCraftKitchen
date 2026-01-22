import 'package:flutter/material.dart';
import 'package:pesanmakan/widgets/homepage/kategori_menu.dart';
import 'package:pesanmakan/widgets/homepage/pencarian.dart';
import 'package:pesanmakan/widgets/homepage/produk_card.dart';
import 'package:pesanmakan/widgets/homepage/promo.dart';
import 'package:pesanmakan/services/produk.dart';
import 'package:pesanmakan/services/keranjang.dart';
import 'package:pesanmakan/models/produk.dart';
import 'package:pesanmakan/screens/main_state.dart';
import 'detail_produk.dart';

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
              horizontal: size.width * 0.04,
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
                          fontSize: size.width * 0.055,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: Icon(
                          Icons.person_outline,
                          size: size.width * 0.065,
                        ),
                        onPressed: () {
                          final mainState = context
                              .findAncestorStateOfType<MainPageState>();
                          if (mainState != null && mounted) {
                            mainState.setState(() {
                              mainState.selectedIndex = 3;
                            });
                          }
                        },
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

                SizedBox(height: size.height * 0.02),

                // Kategori
                CategoryWidget(
                  selected: selectedCategory,
                  onCategorySelected: (value) {
                    setState(() {
                      selectedCategory = value;
                    });
                  },
                ),

                SizedBox(height: size.height * 0.03),

                // Promosi
                Text(
                  'Promosi',
                  style: TextStyle(
                    fontSize: size.width * 0.045,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: size.height * 0.015),

                const PromoWidget(),

                SizedBox(height: size.height * 0.03),

                // Populer
                Text(
                  'Populer',
                  style: TextStyle(
                    fontSize: size.width * 0.045,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: size.height * 0.02),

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
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.75,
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
                              // 🔧 PERBAIKAN WARNING (TANPA UBAH UI / LOGIC)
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