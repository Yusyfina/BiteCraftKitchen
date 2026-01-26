import 'package:flutter/material.dart';
import 'package:pesanmakan/utils/warna.dart';

class CategoryWidget extends StatelessWidget {
  final String selected;
  final Function(String) onCategorySelected;

  const CategoryWidget({
    super.key,
    required this.selected,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String?>> categories = [
      {'label': 'Semua', 'image': null},
      {
        'label': 'Burger',
        'image':
            'https://raw.githubusercontent.com/Yusyfina/gambar-bitecraftkitchenflutter/main/burger.png',
      },
      {
        'label': 'Pizza',
        'image':
            'https://raw.githubusercontent.com/Yusyfina/gambar-bitecraftkitchenflutter/main/pizza.png',
      },
      {
        'label': 'Steak',
        'image':
            'https://raw.githubusercontent.com/Yusyfina/gambar-bitecraftkitchenflutter/main/steik.png',
      },
      {
        'label': 'Minuman',
        'image':
            'https://raw.githubusercontent.com/Yusyfina/gambar-bitecraftkitchenflutter/main/minum4.png',
      },
    ];

    return SizedBox(
      height: 140,
      width: double.infinity,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          final String label = cat['label']!;
          final bool isActive = selected == label;
          final String? imageUrl = cat['image'];

          return Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () => onCategorySelected(label),
              child: Column(
                children: [
                  Container(
                    width: 74,
                    height: 74,
                    decoration: BoxDecoration(
                      color: isActive
                          ? primaryColor
                          : secondaryColor.withAlpha(50),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: imageUrl == null
                          ? Image.network(
                              'https://raw.githubusercontent.com/Yusyfina/gambar-bitecraftkitchenflutter/main/pizzaKeju.png',
                              fit: BoxFit.contain,
                            )
                          : Image.network(imageUrl, fit: BoxFit.contain),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: isActive
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: isActive ? primaryColor : Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}