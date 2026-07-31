import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// App-wide theme mode — toggled from Settings later; defaults to dark (mockup default).
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.dark);
