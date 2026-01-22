import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pesanmakan/models/produk.dart';

class ProductService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<Product>> getProducts(String category, String search) {
    Query<Map<String, dynamic>> query = _db
        .collection('products')
        .where('isAvailable', isEqualTo: true);

    if (category != 'Semua') {
      query = query.where('kategori', isEqualTo: category);
    }

    return query.snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => Product.fromFirestore(doc))
          .where(
            (product) =>
                product.nama.toLowerCase().contains(search.toLowerCase()),
          )
          .toList();
    });
  }
}