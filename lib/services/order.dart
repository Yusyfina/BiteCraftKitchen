import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:pesanmakan/models/item_keranjang.dart';

class OrderService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get userId {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('User belum login');
    }
    return user.uid;
  }

  // Buat pesenan baru
  Future<String> createOrder({
    required List<CartItem> items,
    required int paidAmount,
    required String paymentMethod,
  }) async {
    if (items.isEmpty) {
      throw Exception('Keranjang kosong');
    }

    final noOrder = await generateNoOrder();

    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('User belum login');
    }

    final int subtotal = items.fold<int>(
      0,
      (sum, item) => sum + item.itemTotal,
    );

    const int biayaLayanan = 2000;
    final int total = subtotal + biayaLayanan;

    final docRef = await _db.collection('orders').add({
      'noOrder': noOrder,

      'userId': user.uid,

      'kasir': 'Fina',

      'kasirId': 'admin',

      'orderDate': FieldValue.serverTimestamp(),

      'items': items
          .map(
            (item) => {
              'productId': item.productId,
              'nama': item.nama,
              'qty': item.qty,
              'harga': item.harga,
              'total': item.itemTotal,
            },
          )
          .toList(),

      'subtotal': subtotal,
      'biayaLayanan': biayaLayanan,
      'total': total,
      'paidAmount': paidAmount,
      'change': paidAmount - total,
      'paymentMethod': paymentMethod,
    });

    return docRef.id;
  }

  Future<String> generateNoOrder() async {
    final ref = _db.collection('counter').doc('order');

    return _db.runTransaction((transaction) async {
      final snapshot = await transaction.get(ref);

      int last = snapshot.exists ? snapshot['value'] : 0;
      int next = last + 1;

      transaction.set(ref, {'value': next});

      return 'ORD-${next.toString().padLeft(4, '0')}';
    });
  }

  Future<String> getNamaKasir() async {
    final uid = _auth.currentUser!.uid;

    final doc = await _db.collection('akun').doc(uid).get();
    return doc['nama'];
  }

  // Ambil pesenan berdasarkan ID
  Stream<DocumentSnapshot<Map<String, dynamic>>> getOrderById(String orderId) {
    return _db.collection('orders').doc(orderId).snapshots();
  }
}