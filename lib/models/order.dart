class OrderModel {
  final String id;
  final int total;
  final DateTime orderDate;

  OrderModel({required this.id, required this.total, required this.orderDate});

  factory OrderModel.fromFirestore(String id, Map<String, dynamic> data) {
    return OrderModel(
      id: id,
      total: data['total'] ?? 0,
      orderDate: data['orderDate'].toDate(),
    );
  }
}