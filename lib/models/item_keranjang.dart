class CartItem {
  final String productId;
  final String nama;
  final int harga;
  final int qty;
  final bool isAddon;

  CartItem({
    required this.productId,
    required this.nama,
    required this.harga,
    required this.qty,
    this.isAddon = false,
  });

  int get itemTotal => harga * qty;

  // Dari firestore
  factory CartItem.fromMap(Map<String, dynamic> data) {
    return CartItem(
      productId: data['productId']?.toString() ?? '',
      nama: data['nama']?.toString() ?? '',
      harga: (data['harga'] as num?)?.toInt() ?? 0,
      qty: (data['qty'] as num?)?.toInt() ?? 0,
      isAddon: data['isAddon'] ?? false,
    );
  }

  // ke firestore
  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'nama': nama,
      'harga': harga,
      'qty': qty,
      'itemTotal': itemTotal, // dihitung otomatis
      'isAddon': isAddon,
    };
  }
}