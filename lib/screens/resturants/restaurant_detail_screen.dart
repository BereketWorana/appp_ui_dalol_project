import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/restaurant.dart';

class MenuDish {
  final String name;
  final String description;
  final double price;
  final String? tag;
  int quantity;

  MenuDish({
    required this.name,
    required this.description,
    required this.price,
    this.tag,
    this.quantity = 0,
  });
}

class RestaurantDetailScreen extends ConsumerStatefulWidget {
  final String restaurantId;
  const RestaurantDetailScreen({super.key, required this.restaurantId});

  @override
  ConsumerState<RestaurantDetailScreen> createState() => _RestaurantDetailScreenState();
}

class _RestaurantDetailScreenState extends ConsumerState<RestaurantDetailScreen> {
  static const _gold = Color(0xFFE3A93F);
  static const _bgDark = Color(0xFF0A0A0A);
  static const _cream = Color(0xFFF4EEE0);
  static const _rust = Color(0xFFE08361);

  late Restaurant _restaurant;

  @override
  void initState() {
    super.initState();
    _restaurant = mockRestaurants.firstWhere(
      (r) => r.id == widget.restaurantId,
      orElse: () => mockRestaurants.first,
    );
  }

  int _selectedTab = 0;
  final _tabs = const ['Popular', 'Main dishes', 'Vegetarian', 'Drinks', 'Desserts'];

  final List<MenuDish> _popular = [
    MenuDish(name: 'Doro Wat', description: 'Slow-cooked chicken in berbere sauce, served with injera and a boiled egg.', price: 320, tag: 'Spicy'),
    MenuDish(name: 'Tibs', description: 'Sautéed beef with onions, peppers, and rosemary, served sizzling.', price: 280, quantity: 2),
    MenuDish(name: 'Shiro', description: 'Spiced chickpea stew, a fasting-season staple, served with injera.', price: 210, tag: 'Vegetarian'),
  ];

  final List<MenuDish> _drinks = [
    MenuDish(name: 'Ethiopian Coffee Ceremony', description: 'Freshly roasted beans, brewed in a jebena, served in 3 rounds.', price: 120),
    MenuDish(name: 'Tej (Honey Wine)', description: 'Traditional fermented honey wine, served chilled.', price: 150),
  ];

  int get _cartCount => [..._popular, ..._drinks].fold(0, (sum, d) => sum + d.quantity);
  double get _cartTotal => [..._popular, ..._drinks].fold(0.0, (sum, d) => sum + d.price * d.quantity);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom + 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _hero(),
                Transform.translate(offset: const Offset(0, -20), child: _sheet()),
              ],
            ),
          ),
          if (_cartCount > 0)
            Positioned(left: 14, right: 14, bottom: 14, child: _cartBar()),
        ],
      ),
    );
  }

  Widget _hero() {
    return Container(
      height: 210,
      decoration: const BoxDecoration(color: Color(0xFF4A2F20)),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _circleBtn(Icons.arrow_back, () => context.pop()),
              Row(
                children: [
                  _circleBtn(Icons.share_outlined, () {}),
                  const SizedBox(width: 8),
                  _circleBtn(Icons.favorite, () {}, iconColor: _gold),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sheet() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
      ),
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 36, height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(100)),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(_restaurant.name, style: GoogleFonts.fraunces(fontStyle: FontStyle.italic, fontSize: 22, fontWeight: FontWeight.w600, color: _cream)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('${_restaurant.rating}', style: GoogleFonts.fraunces(fontSize: 18, fontWeight: FontWeight.w700, color: _gold)),
                  Text('${_restaurant.reviewCount} reviews', style: GoogleFonts.inter(fontSize: 9.5, color: _cream.withValues(alpha: 0.6))),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _tag(_restaurant.cuisine),
              const SizedBox(width: 6),
              _tag('Vegetarian friendly'),
              const SizedBox(width: 6),
              _tag('ETB ${_restaurant.avgPrice.toStringAsFixed(0)} avg', gold: true),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Icon(Icons.location_on_outlined, size: 12, color: _cream.withValues(alpha: 0.5)),
              const SizedBox(width: 5),
              Text('${_restaurant.location} · 0.8 km', style: GoogleFonts.inter(fontSize: 11, color: _cream.withValues(alpha: 0.6))),
              const SizedBox(width: 14),
              Icon(Icons.access_time, size: 12, color: _cream.withValues(alpha: 0.5)),
              const SizedBox(width: 5),
              Text('20-30 min', style: GoogleFonts.inter(fontSize: 11, color: _cream.withValues(alpha: 0.6))),
            ],
          ),
          const SizedBox(height: 14),
          _hoursTicket(),
          const SizedBox(height: 6),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _tabs.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final selected = i == _selectedTab;
                return GestureDetector(
                  onTap: () => setState(() => _selectedTab = i),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                    decoration: BoxDecoration(
                      color: selected ? _gold : Colors.white.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(_tabs[i], style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: selected ? const Color(0xFF15120E) : _cream)),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          Text('Popular', style: GoogleFonts.fraunces(fontSize: 16, fontWeight: FontWeight.w600, color: _cream)),
          const SizedBox(height: 4),
          ..._popular.map(_dishRow),
          const SizedBox(height: 12),
          Text('Drinks', style: GoogleFonts.fraunces(fontSize: 16, fontWeight: FontWeight.w600, color: _cream)),
          const SizedBox(height: 4),
          ..._drinks.map(_dishRow),
        ],
      ),
    );
  }

  Widget _hoursTicket() {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
            ),
            child: IntrinsicHeight(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Row(
                      children: [
                        Transform.rotate(angle: 0.785398, child: Container(width: 6, height: 6, color: const Color(0xFF6FC29B))),
                        const SizedBox(width: 6),
                        Text('Open now', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w800, color: _cream)),
                      ],
                    ),
                  ),
                  VerticalDivider(width: 1, color: _cream.withValues(alpha: 0.15)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Text('Closes 10:00 PM', style: GoogleFonts.inter(fontSize: 11, color: _cream.withValues(alpha: 0.6))),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _tag(String text, {bool gold = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: gold ? _gold.withValues(alpha: 0.16) : Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(text, style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: gold ? _gold : _cream)),
    );
  }

  Widget _dishRow(MenuDish dish) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: _cream.withValues(alpha: 0.08)))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(dish.name, style: GoogleFonts.inter(fontSize: 13.5, fontWeight: FontWeight.w700, color: _cream)),
                    if (dish.tag != null) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: (dish.tag == 'Vegetarian' ? const Color(0xFF6FC29B) : _rust).withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Text(dish.tag!,
                            style: GoogleFonts.inter(fontSize: 8, fontWeight: FontWeight.w800,
                                color: dish.tag == 'Vegetarian' ? const Color(0xFF6FC29B) : _rust)),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(dish.description, style: GoogleFonts.inter(fontSize: 11, height: 1.5, color: _cream.withValues(alpha: 0.6))),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('ETB ${dish.price.toStringAsFixed(0)}', style: GoogleFonts.inter(fontSize: 13.5, fontWeight: FontWeight.w700, color: _cream)),
                    dish.quantity == 0
                        ? GestureDetector(
                            onTap: () => setState(() => dish.quantity = 1),
                            child: Container(
                              width: 28, height: 28,
                              decoration: BoxDecoration(color: _gold.withValues(alpha: 0.16), borderRadius: BorderRadius.circular(9)),
                              child: const Icon(Icons.add, size: 13, color: _gold),
                            ),
                          )
                        : Container(
                            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
                            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(9)),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _qtyBtn(Icons.remove, () => setState(() { if (dish.quantity > 0) dish.quantity--; })),
                                SizedBox(width: 20, child: Text('${dish.quantity}', textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: _cream))),
                                _qtyBtn(Icons.add, () => setState(() => dish.quantity++), gold: true),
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

  Widget _cartBar() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('$_cartCount items', style: GoogleFonts.inter(fontSize: 10, color: _cream.withValues(alpha: 0.6))),
                    Text('ETB ${_cartTotal.toStringAsFixed(0)}', style: GoogleFonts.fraunces(fontSize: 17, fontWeight: FontWeight.w700, color: _gold)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
                decoration: BoxDecoration(color: _gold.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(100)),
                child: GestureDetector(
                  onTap: () => context.pushNamed('cart-review'),
                  child: Row(
                    children: [
                      Text('View Cart', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w800, color: const Color(0xFF15120E))),
                      const SizedBox(width: 6),
                      const Icon(Icons.arrow_forward, size: 12, color: Color(0xFF15120E)),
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

  Widget _circleBtn(IconData icon, VoidCallback onTap, {Color? iconColor}) {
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
            child: Icon(icon, color: iconColor ?? _cream, size: 15),
          ),
        ),
      ),
    );
  }
}