import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  final String id;
  final String nama;
  final int harga;
  final String imageUrl;
  final String kategori;
  final String deskripsi;
  final List<Map<String, dynamic>> tambahan;
  final double rating;

  Product({
    required this.id,
    required this.nama,
    required this.harga,
    required this.imageUrl,
    required this.kategori,
    required this.deskripsi,
    required this.tambahan,
    required this.rating,
  });

  factory Product.fromFirestore(
    QueryDocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();

    return Product(
      id: doc.id,
      nama: data['nama'] ?? '',
      harga: (data['harga'] as num).toInt(),
      imageUrl: data['imageUrl'] ?? '',
      kategori: data['kategori'] ?? '',
      deskripsi: data['deskripsi'] ?? '',
      tambahan: List<Map<String, dynamic>>.from(data['tambahan'] ?? []),
      rating: (data['rating'] as num?)?.toDouble() ?? 0.0,
    );
  }
}