import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pesanmakan/main_state.dart';

class ReceiptPage extends StatelessWidget {
  final String orderId;

  const ReceiptPage({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        title: const Text('Struk'),

        // Tombol kembali ke homepage
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const MainPage()),
              (route) => false,
            );
          },
        ),
      ),
      body: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('orders')
            .doc(orderId)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text('Data struk tidak ditemukan'));
          }

          final data = snapshot.data!.data()!;

          // Untuk ambil item
          final List<Map<String, dynamic>> items = [];
          final rawItems = data['items'];

          if (rawItems is List) {
            for (final e in rawItems) {
              if (e is Map) {
                items.add(Map<String, dynamic>.from(e));
              }
            }
          } else if (rawItems is Map) {
            for (final e in rawItems.values) {
              if (e is Map) {
                items.add(Map<String, dynamic>.from(e));
              }
            }
          }

          // Tanggal order
          DateTime date = DateTime.now();
          if (data['orderDate'] is Timestamp) {
            date = (data['orderDate'] as Timestamp).toDate();
          }

          // Total jumlah maknanan
          final int totalQty = items.fold<int>(
            0,
            (sum, item) => sum + _toInt(item['qty']),
          );

          return Center(
            child: Container(
              width: 360,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header(),
                    const Divider(),

                    _info(
                      data['noOrder']?.toString() ?? '-',
                      date,
                      data['kasir']?.toString() ?? '-',
                    ),
                    const Divider(),

                    _itemList(items),
                    const Divider(),

                    _summary(
                      totalQty: totalQty,
                      subtotal: _toInt(data['subtotal']),
                      biaya: _toInt(data['biayaLayanan']),
                      total: _toInt(data['total']),
                    ),
                    const Divider(),
                    _payment(
                      total: _toInt(data['total']),
                      bayar: _toInt(data['paidAmount']),
                    ),

                    const SizedBox(height: 16),
                    const Center(
                      child: Text(
                        'Terimakasih Telah Berbelanja Di Toko Kami',
                        style: TextStyle(fontSize: 12),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // Header toko
  Widget _header() {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: const [
          Text(
            'BiteCraft Kitchen',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 4),
          Text('Jl. Soekarno Hatta No.123', textAlign: TextAlign.center),
          Text('Telp. 085723974973', textAlign: TextAlign.center),
        ],
      ),
    );
  }

  // Info struk
  Widget _info(String orderId, DateTime date, String kasir) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('No. $orderId'),
        Text(
          '${date.day}-${date.month}-${date.year} '
          '${date.hour}:${date.minute.toString().padLeft(2, '0')}',
        ),
        Text('Kasir : $kasir'),
      ],
    );
  }

  // Item list
  Widget _itemList(List<Map<String, dynamic>> items) {
    if (items.isEmpty) {
      return const Text('Tidak ada item');
    }

    return Column(
      children: List.generate(items.length, (index) {
        final item = items[index];

        final nama = item['nama']?.toString() ?? '-';
        final qty = _toInt(item['qty']);
        final harga = _toInt(item['harga']);
        final total = _toInt(item['total'] ?? item['itemTotal']);

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${index + 1}. $nama',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text('$qty x Rp. $harga'), Text('Rp. $total')],
              ),
            ],
          ),
        );
      }),
    );
  }

  // Untuk ringkasan transaksi
  Widget _summary({
    required int totalQty,
    required int subtotal,
    required int biaya,
    required int total,
  }) {
    return Column(
      children: [
        _row('Total QTY', totalQty.toString()),
        _row('Subtotal', 'Rp. $subtotal'),
        _row('Biaya Layanan', 'Rp. $biaya'),
        _row('Total', 'Rp. $total', isBold: true),
      ],
    );
  }

  // Pembayaran
  Widget _payment({required int total, required int bayar}) {
    final int kembali = bayar - total;

    return Column(
      children: [
        _row('Bayar (Tunai)', 'Rp. $bayar'),

        // Kembali hanya muncul kalau ada kembalian
        if (kembali > 0) _row('Kembali', 'Rp. $kembali'),
      ],
    );
  }
}

// Untuk baris pada ringkasan
Widget _row(String left, String right, {bool isBold = false}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          left,
          style: TextStyle(fontWeight: isBold ? FontWeight.bold : null),
        ),
        Text(
          right,
          style: TextStyle(fontWeight: isBold ? FontWeight.bold : null),
        ),
      ],
    ),
  );
}

int _toInt(dynamic value) {
  if (value is int) return value;
  if (value is double) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}