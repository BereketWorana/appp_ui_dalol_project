```dart
name: lib/screens/discovery/search_autocomplete_screen.dart
```dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';

import '../../theme/theme.dart';
import '../../widgets/widgets.dart';
import '../hotels/hotel_detail_screen.dart';

class SearchAutocompleteScreen extends StatefulWidget {
  const SearchAutocompleteScreen({super.key});

  @override
  State<SearchAutocompleteScreen> createState() => _SearchAutocompleteScreenState();
}

class _SearchAutocompleteScreenState extends State<SearchAutocompleteScreen> {
  final _controller = TextEditingController();
  final _allSuggestions = List<String>.from([
    'Addis Ababa',
    'Bahir Dar',
    'Lalibela',
    'Gondar',
    'Dire Dawa',
    'Hotels near me',
    'Traditional restaurants',
  ]);
  List<String> _filtered = [];

  @override
  void initState() {
    super.initState();
    _filtered = _allSuggestions;
    _controller.addListener(_onChange);
  }

  void _onChange() {
    final q = _controller.text.trim().toLowerCase();
    setState(() {
      if (q.isEmpty) {
        _filtered = _allSuggestions;
      } else {
        _filtered = _allSuggestions.where((s) => s.toLowerCase().contains(q)).toList();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dim = Theme.of(context).colorScheme.onSurface.withOpacity(0.6);

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _controller,
          decoration: InputDecoration(
            hintText: 'Search for hotels, restaurants, events',
            border: InputBorder.none,
          ),
          style: GoogleFonts.inter(fontSize: 16),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: AmbientGradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                Text('Recent searches', style: GoogleFonts.inter(color: dim, fontSize: 12)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: _allSuggestions.take(4).map((s) => Chip(label: Text(s))).toList(),
                ),
                const SizedBox(height: 16),
                Text('Suggestions', style: GoogleFonts.inter(color: dim, fontSize: 12)),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.separated(
                    itemCount: _filtered.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final v = _filtered[index];
                      return ListTile(
                        title: Text(v, style: GoogleFonts.inter(fontSize: 15)),
                        leading: const Icon(Icons.location_on_outlined),
                        onTap: () {
                          // Navigate to search results with query
                          context.go('/discover?query=${Uri.encodeQueryComponent(v)}');
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
