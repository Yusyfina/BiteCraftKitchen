import 'package:flutter/material.dart';
import 'package:pesanmakan/models/item_keranjang.dart';
import 'package:pesanmakan/services/keranjang.dart';
import 'package:pesanmakan/utils/warna.dart';

class CartItemCard extends StatelessWidget {
  final CartItem item;
  final CartService cartService;
  final VoidCallback onRefresh;

  const CartItemCard({
    super.key,
    required this.item,
    required this.cartService,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.nama,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                'Rp.${item.harga}',
                style: const TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _qtyButton(Icons.remove, () async {
                    await cartService.decreaseProductQty(item);
                    onRefresh();
                  }),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(item.qty.toString()),
                  ),
                  _qtyButton(Icons.add, () async {
                    await cartService.increaseProductQty(item);
                    onRefresh();
                  }),
                ],
              ),
            ],
          ),
          GestureDetector(
            onTap: () async {
              await cartService.deleteItem(item);
              onRefresh();
            },
            child: const Icon(Icons.close, color: Colors.red),
          ),
        ],
      ),
    );
  }

  Widget _qtyButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 12,
        backgroundColor: primaryColor,
        child: Icon(icon, size: 14, color: Colors.white),
      ),
    );
  }
}