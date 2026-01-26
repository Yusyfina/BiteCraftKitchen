import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class DetailTransaksiPage extends StatelessWidget {
  final String orderId;
  const DetailTransaksiPage({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Transaksi')),
      body: FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        future: FirebaseFirestore.instance
            .collection('orders')
            .doc(orderId)
            .get(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.data!.exists) {
            return const Center(child: Text('Data tidak ditemukan'));
          }

          final data = snapshot.data!.data()!;
          final items = data['items'] ?? [];

          DateTime tanggal = DateTime.now();
          if (data['orderDate'] is Timestamp) {
            tanggal = (data['orderDate'] as Timestamp).toDate();
          }

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text('Order ID: $orderId'),
              Text(DateFormat('dd MMM yyyy HH:mm').format(tanggal)),
              const Divider(),

              ...items.map<Widget>((item) {
                if (item is Map) {
                  return ListTile(
                    title: Text(item['nama'] ?? '-'),
                    subtitle: Text('${item['qty']} x Rp ${item['harga']}'),
                    trailing: Text('Rp ${item['total']}'),
                  );
                }
                return const SizedBox();
              }).toList(),

              const Divider(),
              Text(
                'Total: Rp ${data['total']}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}