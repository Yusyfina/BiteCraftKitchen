import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import 'struk.dart';

class RiwayatTransaksiPage extends StatelessWidget {
  const RiwayatTransaksiPage({super.key});

  @override
  Widget build(BuildContext context) {
    final String uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Transaksi')),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('orders')
            .where('userId', isEqualTo: uid)
            .orderBy('orderDate', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          // Untuk menunggu data yang menghubung ke Firestore
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Error saat mengambil data dari Firestore
          if (snapshot.hasError) {
            return const Center(
              child: Text('Terjadi kesalahan saat memuat data'),
            );
          }

          // Cek apakah ada data transaksi
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('Belum ada transaksi'));
          }

          final docs = snapshot.data!.docs;

          return ListView.separated(
            itemCount: docs.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data();

              // Tanggal transaksi
              DateTime tanggal = DateTime.now();
              if (data['orderDate'] is Timestamp) {
                tanggal = (data['orderDate'] as Timestamp).toDate();
              }

              final int total = _toInt(data['total']);

              return ListTile(
                leading: const Icon(Icons.receipt_long),
                title: Text(
                  'Total: Rp ${NumberFormat.decimalPattern('id').format(total)}',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(DateFormat('dd-MM-yyyy HH:mm').format(tanggal)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // Detail struk transaksi
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ReceiptPage(orderId: doc.id),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  // Untuk mengonversi dynamic ke int
  int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }
}