import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:pesanmakan/models/produk.dart';
import 'package:pesanmakan/models/item_keranjang.dart';

class CartService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get userId {
    final user = _auth.currentUser;
    if (user == null) throw Exception('User belum login');
    return user.uid;
  }

  // Tambah dan update item keranjang
  Future<void> addToCart(Product product) async {
    final cartRef = _db.collection('users').doc(userId).collection('cart');

    final snapshot = await cartRef
        .where('productId', isEqualTo: product.id)
        .limit(1)
        .get();

    if (snapshot.docs.isNotEmpty) {
      final doc = snapshot.docs.first;
      final qty = (doc['qty'] as num).toInt() + 1;

      await doc.reference.update({
        'qty': qty,
        'itemTotal': qty * product.harga,
      });
    } else {
      await cartRef.add({
        'productId': product.id,
        'nama': product.nama,
        'harga': product.harga,
        'qty': 1,
        'itemTotal': product.harga,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }

  // Tambah jumlah produk
  Future<void> increaseProductQty(CartItem item) async {
    final cartRef = _db.collection('users').doc(userId).collection('cart');

    final snapshot = await cartRef
        .where('productId', isEqualTo: item.productId)
        .limit(1)
        .get();

    if (snapshot.docs.isEmpty) return;

    final doc = snapshot.docs.first;
    final newQty = item.qty + 1;

    await doc.reference.update({
      'qty': newQty,
      'itemTotal': newQty * item.harga,
    });
  }

  // Mengurangi jumlah produk
  Future<void> decreaseProductQty(CartItem item) async {
    final cartRef = _db.collection('users').doc(userId).collection('cart');

    final snapshot = await cartRef
        .where('productId', isEqualTo: item.productId)
        .limit(1)
        .get();

    if (snapshot.docs.isEmpty) return;

    final doc = snapshot.docs.first;

    if (item.qty > 1) {
      final newQty = item.qty - 1;
      await doc.reference.update({
        'qty': newQty,
        'itemTotal': newQty * item.harga,
      });
    } else {
      await doc.reference.delete();
    }
  }

  // Hapus item keranjang
  Future<void> deleteItem(CartItem item) async {
    final cartRef = _db.collection('users').doc(userId).collection('cart');

    final snapshot = await cartRef
        .where('productId', isEqualTo: item.productId)
        .limit(1)
        .get();

    if (snapshot.docs.isNotEmpty) {
      await snapshot.docs.first.reference.delete();
    }
  }

  // Untuk mendapatkan semua item keranjang
  Future<List<CartItem>> getCartItems() async {
    final snapshot = await _db
        .collection('users')
        .doc(userId)
        .collection('cart')
        .orderBy('createdAt')
        .get();

    return snapshot.docs.map((doc) => CartItem.fromMap(doc.data())).toList();
  }

  Stream<List<CartItem>> streamCartItems() {
    return _db
        .collection('users')
        .doc(userId)
        .collection('cart')
        .orderBy('createdAt')
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => CartItem.fromMap(doc.data()))
              .toList();
        });
  }
}