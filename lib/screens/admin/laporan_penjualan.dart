import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:pesanmakan/screens/admin/detail_transaksi.dart';
import 'package:pesanmakan/utils/warna.dart';

class LaporanPenjualanPage extends StatelessWidget {
  const LaporanPenjualanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        title: const Text('Laporan Penjualan'),
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('orders')
            .orderBy('orderDate', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('Belum ada transaksi'));
          }

          final docs = snapshot.data!.docs;

          // Hitung Ringkasan Penjualan
          int totalPenjualan = 0;
          int totalTransaksi = docs.length;
          int totalItem = 0;

          for (final doc in docs) {
            final data = doc.data();

            totalPenjualan += _toInt(data['total']);

            final items = data['items'];
            if (items is List) {
              for (final item in items) {
                if (item is Map) {
                  totalItem += _toInt(item['qty']);
                }
              }
            }
          }

          final rataRata = totalTransaksi == 0
              ? 0
              : totalPenjualan ~/ totalTransaksi;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _summaryCard(
                  icon: Icons.bar_chart,
                  title: 'Total Penjualan',
                  value: 'Rp ${_rupiah(totalPenjualan)}',
                ),
                _summaryCard(
                  icon: Icons.receipt_long,
                  title: 'Jumlah Transaksi',
                  value: '$totalTransaksi Transaksi',
                ),
                _summaryCard(
                  icon: Icons.inventory_2,
                  title: 'Produk Terjual',
                  value: '$totalItem Item',
                ),
                _summaryCard(
                  icon: Icons.attach_money,
                  title: 'Rata-rata Penjualan',
                  value: 'Rp ${_rupiah(rataRata)} / Transaksi',
                ),

                const SizedBox(height: 16),

                // Judul Tabel
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Tabel Penjualan',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 8),

                // Tabel Penjualan
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Table(
                      border: TableBorder(
                        verticalInside: BorderSide(
                          color: Colors.grey.shade400,
                          width: 1,
                        ),
                        horizontalInside: BorderSide(
                          color: Colors.grey.shade300,
                          width: 1,
                        ),
                      ),
                      columnWidths: const {
                        0: FixedColumnWidth(140),
                        1: FixedColumnWidth(160),
                        2: FixedColumnWidth(120),
                        3: FixedColumnWidth(120),
                      },
                      children: [
                        // Header
                        TableRow(
                          decoration: const BoxDecoration(color: primaryColor),
                          children: const [
                            _HeaderCell('Tanggal'),
                            _HeaderCell('Order ID'),
                            _HeaderCell('Harga'),
                            _HeaderCell('Total'),
                          ],
                        ),

                        // Data
                        ...docs.map((doc) {
                          final data = doc.data();

                          DateTime tanggal = DateTime.now();
                          if (data['orderDate'] is Timestamp) {
                            tanggal = (data['orderDate'] as Timestamp).toDate();
                          }

                          final subtotal = _toInt(data['subtotal']);
                          final total = _toInt(data['total']);

                          return TableRow(
                            children: [
                              _BodyCell(
                                DateFormat('dd MMM yyyy').format(tanggal),
                              ),

                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          DetailTransaksiPage(orderId: doc.id),
                                    ),
                                  );
                                },
                                child: _BodyCell(
                                  doc.id,
                                  isBold: true,
                                  color: Colors.blue,
                                ),
                              ),

                              _BodyCell('Rp ${_rupiah(subtotal)}'),

                              _BodyCell(
                                'Rp ${_rupiah(total)}',
                                isBold: true,
                                color: Colors.black,
                              ),
                            ],
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // Kartu ringkasan penjualan
  Widget _summaryCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(icon, color: primaryColor),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // fungsi
  static int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  static String _rupiah(dynamic value) {
    return NumberFormat.decimalPattern('id').format(_toInt(value));
  }
}

// Cell tabel
class _HeaderCell extends StatelessWidget {
  final String text;
  const _HeaderCell(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _BodyCell extends StatelessWidget {
  final String text;
  final bool isBold;
  final Color? color;

  const _BodyCell(this.text, {this.isBold = false, this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          color: color ?? Colors.black,
        ),
      ),
    );
  }
}