import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/app_theme.dart';
import 'presentation/screens/product_list_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: ProductsApp(),
    ),
  );
}

class ProductsApp extends StatelessWidget {
  const ProductsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Products',
      theme: AppTheme.light,
      home: const ProductListScreen(),
    );
  }
}
