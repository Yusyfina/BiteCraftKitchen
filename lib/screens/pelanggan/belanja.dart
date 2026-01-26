import 'package:flutter/material.dart';
import 'package:pesanmakan/services/keranjang.dart';
import 'package:pesanmakan/services/order.dart';
import 'package:pesanmakan/models/item_keranjang.dart';
import 'package:pesanmakan/utils/warna.dart';
import 'struk.dart';
import 'package:pesanmakan/widgets/belanja/item_keranjang.dart';
import 'package:pesanmakan/widgets/belanja/pembayaran.dart';
import 'package:pesanmakan/widgets/belanja/ringkasan.dart';
import 'package:pesanmakan/widgets/belanja/checkout.dart';

class BelanjaPage extends StatefulWidget {
  const BelanjaPage({super.key});

  @override
  State<BelanjaPage> createState() => _BelanjaPageState();
}

class _BelanjaPageState extends State<BelanjaPage> {
  final CartService cartService = CartService();
  final OrderService orderService = OrderService();

  static const int biayaLayanan = 2000;

  Future<void> _refresh() async {
    setState(() {});
  }

  Future<void> _processOrder() async {
    try {
      final items = await cartService.getCartItems();
      if (items.isEmpty) return;

      final subtotal = items.fold(0, (sum, item) => sum + item.itemTotal);
      final total = subtotal + biayaLayanan;

      final orderId = await orderService.createOrder(
        items: items,
        paidAmount: total,
        paymentMethod: 'Tunai',
      );

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => ReceiptPage(orderId: orderId)),
      );
    } catch (e) {
      debugPrint('ERROR ORDER: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Gagal menyimpan pesanan')));
    }
  }

  Future<void> _showConfirmDialog(int total) async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          titlePadding: EdgeInsets.zero,
          title: Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: const Center(
              child: Text(
                'PERINGATAN!!',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 10),
          content: const SizedBox(
            width: double.infinity,
            child: Text(
              'Apakah Pesanan Anda Sudah Benar?',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15),
            ),
          ),

          actionsAlignment: MainAxisAlignment.spaceBetween,
          actionsPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Kembali',
                style: TextStyle(color: primaryColor),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
                _processOrder();
              },
              child: Text(
                'Bayar Rp.$total',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        title: StreamBuilder<List<CartItem>>(
          stream: cartService.streamCartItems(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return const Text('Keranjang');

            final totalItem = snapshot.data!.fold(
              0,
              (sum, item) => sum + item.qty,
            );

            return Text('$totalItem item di Keranjang');
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * 0.08,
          vertical: MediaQuery.of(context).size.height * 0.02,
        ),
        child: StreamBuilder<List<CartItem>>(
          stream: cartService.streamCartItems(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text('Keranjang kosong'));
            }

            final items = snapshot.data!;
            final subtotal = items.fold(0, (sum, item) => sum + item.itemTotal);
            final total = subtotal + biayaLayanan;

            return Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.zero,
                    itemCount: items.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      return CartItemCard(
                        item: items[index],
                        cartService: cartService,
                        onRefresh: _refresh,
                      );
                    },
                  ),
                ),

                const PaymentSection(),

                SummarySection(subtotal: subtotal, biayaLayanan: biayaLayanan),

                CheckoutBar(
                  total: total,
                  onPay: () => _showConfirmDialog(total),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}