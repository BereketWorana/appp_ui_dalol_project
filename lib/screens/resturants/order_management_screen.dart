import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/theme.dart';
import '../../widgets/widgets.dart';

enum OrderStatus { pending, confirmed, ready, completed }

class RestaurantOrder {
  final String id;
  final String customerName;
  final String customerInitials;
  final String? customerAvatar;
  final bool isDelivery;
  final List<String> items;
  final double total;
  int secondsToAccept;
  OrderStatus status;

  RestaurantOrder({
    required this.id,
    required this.customerName,
    required this.customerInitials,
    required this.isDelivery,
    required this.items,
    required this.total,
    required this.secondsToAccept,
    this.status = OrderStatus.pending,
    this.customerAvatar,
  });
}

class OrderManagementScreen extends ConsumerStatefulWidget {
  const OrderManagementScreen({super.key});

  @override
  ConsumerState<OrderManagementScreen> createState() => _OrderManagementScreenState();
}

class _OrderManagementScreenState extends ConsumerState<OrderManagementScreen> {
  static const _gold = AppColors.accent;
  static const _bgDark = AppColors.darkBg;
  static const _cream = AppColors.cream;
  static const _green = AppColors.success;
  static const _rust = AppColors.error;

  int _selectedTab = 0;
  Timer? _timer;

  final List<RestaurantOrder> _orders = [
    RestaurantOrder(
      id: '#4821',
      customerName: 'Helen M.',
      customerInitials: 'HM',
      customerAvatar: 'assets/images/avatars/helen_m.png',
      isDelivery: true,
      items: const ['1× Doro Wat — ETB 320', '2× Tibs — ETB 560', '1× Coffee Ceremony — ETB 120'],
      total: 1000,
      secondsToAccept: 252,
    ),
    RestaurantOrder(
      id: '#4820',
      customerName: 'Dawit T.',
      customerInitials: 'DT',
      customerAvatar: 'assets/images/avatars/dawit_t.png',
      isDelivery: false,
      items: const ['1× Shiro — ETB 210', '1× Tej — ETB 150'],
      total: 360,
      secondsToAccept: 124,
    ),
    RestaurantOrder(
      id: '#4819',
      customerName: 'Selam B.',
      customerInitials: 'SB',
      customerAvatar: 'assets/images/avatars/selam_b.png',
      isDelivery: true,
      items: const ['2× Doro Wat — ETB 640'],
      total: 640,
      secondsToAccept: 58,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        for (final order in _orders) {
          if (order.status == OrderStatus.pending && order.secondsToAccept > 0) {
            order.secondsToAccept--;
          }
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatTime(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }

  void _accept(RestaurantOrder order) {
    setState(() => order.status = OrderStatus.confirmed);
  }

  void _reject(RestaurantOrder order) {
    setState(() => _orders.remove(order));
  }

  @override
  Widget build(BuildContext context) {
    final visibleOrders = _orders.where((o) => o.status == OrderStatus.pending).toList();

    return Scaffold(
      backgroundColor: _bgDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: 22, right: 22, top: 8,
            bottom: MediaQuery.of(context).padding.bottom + 36,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Orders', style: GoogleFonts.fraunces(fontStyle: FontStyle.italic, fontSize: 20, fontWeight: FontWeight.w600, color: _cream)),
                      Text('Ben Abeba · Today', style: GoogleFonts.inter(fontSize: 11, color: _cream.withValues(alpha: 0.6))),
                    ],
                  ),
                  Stack(
                    children: [
                      _circleBtn(Icons.notifications_outlined, () {}),
                      Positioned(
                        top: 8, right: 9,
                        child: Container(
                          width: 7, height: 7,
                          decoration: BoxDecoration(color: _green, shape: BoxShape.circle, border: Border.all(color: AppColors.darkSurface, width: 1.5)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  _statCard('${visibleOrders.length}', 'New', _gold),
                  const SizedBox(width: 8),
                  _statCard('${_orders.where((o) => o.status == OrderStatus.confirmed || o.status == OrderStatus.ready).length}', 'In progress', _cream),
                  const SizedBox(width: 8),
                  _statCard('86', 'Completed', _green),
                  const SizedBox(width: 8),
                  _statCard('24.6K', 'ETB today', _cream),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _tab('New', 0, badge: visibleOrders.length),
                    const SizedBox(width: 8),
                    _tab('Preparing', 1),
                    const SizedBox(width: 8),
                    _tab('Ready', 2),
                    const SizedBox(width: 8),
                    _tab('Completed', 3),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ...visibleOrders.map(_orderCard),
              if (visibleOrders.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 30),
                  child: Center(
                    child: Text('No new orders right now', style: GoogleFonts.inter(fontSize: 13, color: _cream.withValues(alpha: 0.4))),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tab(String label, int index, {int? badge}) {
    final selected = _selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? _gold : Colors.white.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(100),
          border: selected ? null : Border.all(color: Colors.white.withValues(alpha: 0.22)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: selected ? AppColors.darkOnAccent : _cream)),
            if (badge != null && badge > 0) ...[
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: selected ? AppColors.darkOnAccent.withValues(alpha: 0.25) : _rust.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text('$badge', style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w800, color: Colors.white)),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _statCard(String value, String label, Color color) {
    return Expanded(
      child: _glassBox(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          children: [
            Text(value, style: GoogleFonts.fraunces(fontSize: 19, fontWeight: FontWeight.w700, color: color)),
            const SizedBox(height: 2),
            Text(label.toUpperCase(), style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700, color: _cream.withValues(alpha: 0.42))),
          ],
        ),
      ),
    );
  }

  Widget _orderCard(RestaurantOrder order) {
    final urgent = order.secondsToAccept < 90;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: _glassBox(
        border: urgent ? Border.all(color: _gold.withValues(alpha: 0.4), width: 1.5) : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Order ${order.id}', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w800, color: _cream)),
                    Text('Placed a few min ago', style: GoogleFonts.inter(fontSize: 10.5, color: _cream.withValues(alpha: 0.42))),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: (order.secondsToAccept < 60 ? _rust : _gold).withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.access_time, size: 11, color: order.secondsToAccept < 60 ? _rust : _gold),
                      const SizedBox(width: 5),
                      Text('Accept in ${_formatTime(order.secondsToAccept)}',
                          style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w800, color: order.secondsToAccept < 60 ? _rust : _gold)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Container(
                  width: 26, height: 26,
                  clipBehavior: Clip.hardEdge,
                  decoration: const BoxDecoration(shape: BoxShape.circle, gradient: LinearGradient(colors: [AppColors.accent, Color(0xFFC47F2A)])),
                  child: order.customerAvatar != null
                      ? Image.asset(order.customerAvatar!, fit: BoxFit.cover, errorBuilder: (_, _, _) => _initialsFallback(order.customerInitials))
                      : _initialsFallback(order.customerInitials),
                ),
                const SizedBox(width: 8),
                Text(order.customerName, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: _cream)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: (order.isDelivery ? _gold : _green).withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(order.isDelivery ? 'Delivery' : 'Pickup',
                      style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w800, color: order.isDelivery ? _gold : _green)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...order.items.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(item, style: GoogleFonts.inter(fontSize: 12, color: _cream.withValues(alpha: 0.6))),
            )),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.only(top: 10),
              decoration: BoxDecoration(border: Border(top: BorderSide(color: _cream.withValues(alpha: 0.1)))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('ETB ${order.total.toStringAsFixed(0)}', style: GoogleFonts.fraunces(fontSize: 15, fontWeight: FontWeight.w700, color: _gold)),
                  Row(
                    children: [
                      OutlinedButton(
                        onPressed: () => _reject(order),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                          side: BorderSide(color: _rust.withValues(alpha: 0.5), width: 1.5),
                        ),
                        child: Text('Reject', style: GoogleFonts.inter(fontSize: 11.5, fontWeight: FontWeight.w800, color: _rust)),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () => _accept(order),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _gold,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                        ),
                        child: Text('Accept order', style: GoogleFonts.inter(fontSize: 11.5, fontWeight: FontWeight.w800, color: AppColors.darkOnAccent)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circleBtn(IconData icon, VoidCallback onTap) {
    return GlassContainer(
      width: 38, height: 38,
      borderRadius: BorderRadius.circular(AppRadii.avatar),
      onTap: onTap,
      child: Center(child: Icon(icon, color: _cream, size: 15)),
    );
  }

  Widget _glassBox({required Widget child, EdgeInsetsGeometry? padding, BoxBorder? border}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: border,
      ),
      child: GlassContainer(
        borderRadius: BorderRadius.circular(20),
        padding: padding ?? const EdgeInsets.all(16),
        child: child,
      ),
    );
  }

  Widget _initialsFallback(String initials) {
    return Center(child: Text(initials, style: GoogleFonts.fraunces(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.darkOnAccent)));
  }
}