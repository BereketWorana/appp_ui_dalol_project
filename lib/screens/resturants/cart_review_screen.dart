import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class CartItem {
  final String name;
  final String note;
  final double price;
  int quantity;

  CartItem({
    required this.name,
    required this.note,
    required this.price,
    this.quantity = 1,
  });
}

enum DeliveryMethod { delivery, pickup }

class CartReviewScreen extends ConsumerStatefulWidget {
  const CartReviewScreen({super.key});

  @override
  ConsumerState<CartReviewScreen> createState() => _CartReviewScreenState();
}

class _CartReviewScreenState extends ConsumerState<CartReviewScreen> {
  static const _gold = Color(0xFFE3A93F);
  static const _bgDark = Color(0xFF0A0A0A);
  static const _cream = Color(0xFFF4EEE0);

  DeliveryMethod _delivery = DeliveryMethod.delivery;
  final _noteController = TextEditingController(text: 'Ring the bell twice');

  final List<CartItem> _items = [
    CartItem(name: 'Doro Wat', note: 'Extra spicy, no egg', price: 320, quantity: 1),
    CartItem(name: 'Tibs', note: 'No note', price: 280, quantity: 2),
    CartItem(name: 'Ethiopian Coffee Ceremony', note: 'No note', price: 120, quantity: 1),
  ];

  double get _subtotal =>
      _items.fold(0, (sum, item) => sum + item.price * item.quantity);
  double get _deliveryFee => _delivery == DeliveryMethod.delivery ? 60 : 0;
  static const double _serviceFee = 25;
  double get _total => _subtotal + _deliveryFee + _serviceFee;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: 24, right: 24, top: 8,
            bottom: MediaQuery.of(context).padding.bottom + 36,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _circleBtn(Icons.arrow_back, () => Navigator.of(context).maybePop()),
                  Text('Your order',
                      style: GoogleFonts.fraunces(fontStyle: FontStyle.italic, fontSize: 20, fontWeight: FontWeight.w600, color: _cream)),
                  const SizedBox(width: 38),
                ],
              ),
              const SizedBox(height: 20),
              _glassBox(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Row(
                  children: [
                    Icon(Icons.storefront_outlined, color: _cream.withValues(alpha: 0.6), size: 18),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Ben Abeba', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w800, color: _cream)),
                          Text('Lalibela · 20-30 min', style: GoogleFonts.inter(fontSize: 10.5, color: _cream.withValues(alpha: 0.6))),
                        ],
                      ),
                    ),
                    Text('Change', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: _gold)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ..._items.map(_cartItemRow),
              GestureDetector(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: _gold.withValues(alpha: 0.4), width: 1.5),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.add, size: 12, color: _gold),
                      const SizedBox(width: 7),
                      Text('Add more items', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: _gold)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              _label('Delivery method'),
              Row(
                children: [
                  _deliveryChip('Delivery', Icons.moped_outlined, DeliveryMethod.delivery),
                  const SizedBox(width: 8),
                  _deliveryChip('Pickup', Icons.storefront_outlined, DeliveryMethod.pickup),
                ],
              ),
              const SizedBox(height: 14),
              _glassBox(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Row(
                  children: [
                    Icon(Icons.edit_outlined, color: _cream.withValues(alpha: 0.5), size: 14),
                    const SizedBox(width: 9),
                    Expanded(
                      child: TextField(
                        controller: _noteController,
                        style: GoogleFonts.inter(fontSize: 12.5, fontWeight: FontWeight.w600, color: _cream),
                        decoration: InputDecoration(
                          hintText: 'Add a note for the restaurant',
                          hintStyle: TextStyle(color: _cream.withValues(alpha: 0.4)),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              _glassBox(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Row(
                  children: [
                    const Icon(Icons.local_offer_outlined, color: _gold, size: 15),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text('Have a promo code?', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: _cream)),
                    ),
                    Text('Apply', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w800, color: _gold)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _label('Bill summary'),
              _billRow('Subtotal', _subtotal),
              _billRow('Delivery fee', _deliveryFee),
              _billRow('Service fee', _serviceFee),
              Container(
                margin: const EdgeInsets.only(top: 14),
                padding: const EdgeInsets.only(top: 14),
                decoration: BoxDecoration(border: Border(top: BorderSide(color: _cream.withValues(alpha: 0.1)))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w800, color: _cream)),
                    Text('ETB ${_total.toStringAsFixed(0)}',
                        style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w800, color: _cream)),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _gold,
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Proceed to Checkout',
                          style: GoogleFonts.inter(fontSize: 14.5, fontWeight: FontWeight.w800, color: const Color(0xFF15120E))),
                      Row(
                        children: [
                          Text('ETB ${_total.toStringAsFixed(0)}',
                              style: GoogleFonts.inter(fontSize: 14.5, fontWeight: FontWeight.w800, color: const Color(0xFF15120E))),
                          const SizedBox(width: 6),
                          const Icon(Icons.arrow_forward, size: 14, color: Color(0xFF15120E)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _cartItemRow(CartItem item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 64, height: 64,
            decoration: BoxDecoration(color: const Color(0xFF4A3320), borderRadius: BorderRadius.circular(14)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: _cream)),
                Text(item.note, style: GoogleFonts.inter(fontSize: 10.5, color: _cream.withValues(alpha: 0.42))),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('ETB ${(item.price * item.quantity).toStringAsFixed(0)}',
                        style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: _cream)),
                    _glassBox(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _qtyBtn(Icons.remove, () => setState(() {
                            if (item.quantity > 1) item.quantity--;
                          })),
                          SizedBox(width: 20, child: Text('${item.quantity}',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: _cream))),
                          _qtyBtn(Icons.add, () => setState(() => item.quantity++), gold: true),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _qtyBtn(IconData icon, VoidCallback onTap, {bool gold = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 22, height: 22,
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6)),
        child: Icon(icon, size: 10, color: gold ? _gold : _cream),
      ),
    );
  }

  Widget _deliveryChip(String label, IconData icon, DeliveryMethod value) {
    final selected = _delivery == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _delivery = value),
        child: _glassBox(
          padding: const EdgeInsets.symmetric(vertical: 12),
          border: selected ? Border.all(color: _gold, width: 1.5) : null,
          child: Column(
            children: [
              Icon(icon, size: 16, color: _gold),
              const SizedBox(height: 5),
              Text(label, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: _cream)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _billRow(String label, double amount) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.inter(fontSize: 12.5, color: _cream.withValues(alpha: 0.6))),
          Text('ETB ${amount.toStringAsFixed(0)}', style: GoogleFonts.inter(fontSize: 12.5, color: _cream)),
        ],
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(text.toUpperCase(),
          style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 0.05, color: _cream.withValues(alpha: 0.42))),
    );
  }

  Widget _circleBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(19),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            width: 38, height: 38,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
            ),
            child: Icon(icon, color: _cream, size: 15),
          ),
        ),
      ),
    );
  }

  Widget _glassBox({required Widget child, EdgeInsetsGeometry? padding, BoxBorder? border}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: padding ?? const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(16),
            border: border ?? Border.all(color: Colors.white.withValues(alpha: 0.22)),
          ),
          child: child,
        ),
      ),
    );
  }
}