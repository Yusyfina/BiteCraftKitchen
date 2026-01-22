import 'package:flutter/material.dart';
import 'package:pesanmakan/models/produk.dart';
import 'package:pesanmakan/services/keranjang.dart';
import 'tambah_item.dart';

class AddonList extends StatelessWidget {
  final Product product;
  final CartService cartService;
  final ScaffoldMessengerState messenger;

  const AddonList({
    super.key,
    required this.product,
    required this.cartService,
    required this.messenger,
  });

  @override
  Widget build(BuildContext context) {
    if (product.tambahan.isEmpty) return const SizedBox();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tambahan',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: product.tambahan.length,
            separatorBuilder: (context, item) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final addon = product.tambahan[index];

              final hargaAddon = addon['harga'];
              final int harga = hargaAddon is num
                  ? hargaAddon.toInt()
                  : int.tryParse(hargaAddon.toString()) ?? 0;

              return AddonItem(
                label: addon['nama']?.toString() ?? '',
                imageUrl: addon['imageUrl']?.toString() ?? '',
                harga: harga,
                onAdd: () async {
                  await cartService.addToCart(
                    Product(
                      id: '${product.id}_${addon['nama']}',
                      nama: addon['nama']?.toString() ?? '',
                      harga: harga,
                      imageUrl: addon['imageUrl']?.toString() ?? '',
                      kategori: 'Tambahan',
                      deskripsi: '',
                      tambahan: const [],
                      rating: 0,
                    ),
                  );

                  messenger.showSnackBar(
                    SnackBar(content: Text('${addon['nama']} ditambahkan')),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}