import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/theme.dart';
import '../../widgets/widgets.dart';

class MenuEditorItem {
  final String name;
  final String description;
  final double price;
  final String? tag;
  bool available;
  final String? imagePath;

  MenuEditorItem({
    required this.name,
    required this.description,
    required this.price,
    this.tag,
    this.available = true,
    this.imagePath,
  });
}

class MenuEditorScreen extends ConsumerStatefulWidget {
  const MenuEditorScreen({super.key});

  @override
  ConsumerState<MenuEditorScreen> createState() => _MenuEditorScreenState();
}

class _MenuEditorScreenState extends ConsumerState<MenuEditorScreen> {
  static const _gold = AppColors.accent;
  static const _bgDark = AppColors.darkBg;
  static const _cream = AppColors.cream;
  static const _rust = AppColors.error;

  int _selectedCategory = 0;
  final _categories = const ['Main dishes', 'Vegetarian', 'Drinks', 'Desserts'];

  final List<MenuEditorItem> _mainDishes = [
    MenuEditorItem(name: 'Doro Wat', description: 'Slow-cooked chicken in berbere sauce, served with injera.', price: 320, tag: 'Spicy', imagePath: 'assets/images/menu/doro_wat.jpg'),
    MenuEditorItem(name: 'Tibs', description: 'Sautéed beef with onions, peppers, and rosemary.', price: 280, imagePath: 'assets/images/menu/tibs.jpg'),
    MenuEditorItem(name: 'Kitfo', description: 'Minced raw beef seasoned with mitmita and spiced butter.', price: 350, available: false, imagePath: 'assets/images/menu/kitfo.jpg'),
  ];

  final List<MenuEditorItem> _vegetarian = [
    MenuEditorItem(name: 'Shiro', description: 'Spiced chickpea stew, served with injera.', price: 210, imagePath: 'assets/images/menu/shiro.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    final currentList = _selectedCategory == 0
        ? _mainDishes
        : _selectedCategory == 1
            ? _vegetarian
            : <MenuEditorItem>[];

    return Scaffold(
      backgroundColor: _bgDark,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(
                left: 22, right: 22, top: 8,
                bottom: MediaQuery.of(context).padding.bottom + 90,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _circleBtn(Icons.arrow_back, () => context.pop()),
                      Text('Edit menu', style: GoogleFonts.fraunces(fontStyle: FontStyle.italic, fontSize: 20, fontWeight: FontWeight.w600, color: _cream)),
                      _circleBtn(Icons.add, () {}, gold: true),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _glassBox(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                    child: Row(
                      children: [
                        Icon(Icons.search, color: _cream.withValues(alpha: 0.45), size: 14),
                        const SizedBox(width: 9),
                        Text('Search menu items...', style: GoogleFonts.inter(fontSize: 12.5, fontWeight: FontWeight.w600, color: _cream.withValues(alpha: 0.5))),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    height: 40,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, i) {
                        final selected = i == _selectedCategory;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedCategory = i),
                          child: _glassBox(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                            color: selected ? _gold : null,
                            child: Text(_categories[i],
                                style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: selected ? AppColors.darkOnAccent : _cream)),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(_categories[_selectedCategory],
                              style: GoogleFonts.fraunces(fontSize: 16, fontWeight: FontWeight.w600, color: _cream)),
                          const SizedBox(width: 8),
                          Text('${currentList.length} items',
                              style: GoogleFonts.inter(fontSize: 10.5, color: _cream.withValues(alpha: 0.42))),
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(Icons.add, size: 10, color: _gold),
                          const SizedBox(width: 4),
                          Text('Add item', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w800, color: _gold)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (currentList.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 30),
                      child: Center(child: Text('No items yet in this category',
                          style: GoogleFonts.inter(fontSize: 13, color: _cream.withValues(alpha: 0.4)))),
                    )
                  else
                    ...currentList.map(_menuItemRow),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Container(
        width: 56, height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(colors: [Color(0xFFF0C169), Color(0xFFE3A93F), Color(0xFFC98F30)]),
          boxShadow: [BoxShadow(color: _gold.withValues(alpha: 0.5), blurRadius: 20, offset: const Offset(0, 8))],
        ),
        child: IconButton(
          icon: const Icon(Icons.add, color: AppColors.darkOnAccent),
          onPressed: () {},
        ),
      ),
    );
  }

  Widget _menuItemRow(MenuEditorItem item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Opacity(
        opacity: item.available ? 1.0 : 0.6,
        child: _glassBox(
          child: Row(
            children: [
              item.imagePath != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(item.imagePath!, width: 58, height: 58, fit: BoxFit.cover),
                    )
                  : Container(width: 58, height: 58, decoration: BoxDecoration(color: const Color(0xFF4A3320), borderRadius: BorderRadius.circular(12))),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(item.name, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: _cream)),
                        const SizedBox(width: 6),
                        if (!item.available)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(color: _rust.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(100)),
                            child: Text('Sold out', style: GoogleFonts.inter(fontSize: 8.5, fontWeight: FontWeight.w800, color: _rust)),
                          )
                        else if (item.tag != null)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(color: _rust.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(100)),
                            child: Text(item.tag!, style: GoogleFonts.inter(fontSize: 8.5, fontWeight: FontWeight.w800, color: _rust)),
                          ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(item.description,
                        maxLines: 1, overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(fontSize: 10.5, color: _cream.withValues(alpha: 0.6))),
                    const SizedBox(height: 4),
                    Text('ETB ${item.price.toStringAsFixed(0)}', style: GoogleFonts.inter(fontSize: 12.5, fontWeight: FontWeight.w700, color: _cream)),
                  ],
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Switch(
                    value: item.available,
                    activeThumbColor: _gold,
                    onChanged: (v) => setState(() => item.available = v),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 26, height: 26,
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                      child: const Icon(Icons.edit_outlined, size: 12, color: _cream),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _circleBtn(IconData icon, VoidCallback onTap, {bool gold = false}) {
    return GlassContainer(
      width: 38, height: 38,
      borderRadius: BorderRadius.circular(AppRadii.avatar),
      onTap: onTap,
      child: Center(child: Icon(icon, color: gold ? _gold : _cream, size: 15)),
    );
  }

  Widget _glassBox({required Widget child, EdgeInsetsGeometry? padding, Color? color}) {
    if (color != null) {
      return Container(
        padding: padding ?? const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(18),
        ),
        child: child,
      );
    }
    return GlassContainer(
      borderRadius: BorderRadius.circular(18),
      padding: padding ?? const EdgeInsets.all(14),
      child: child,
    );
  }
}