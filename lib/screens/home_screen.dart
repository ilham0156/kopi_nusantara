import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_theme.dart';
import '../providers/menu_provider.dart';
import '../widgets/category_chips.dart';
import '../widgets/header_banner.dart';
import '../widgets/menu_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = context.watch<MenuProvider>().items;

    return Scaffold(
      body: Column(
        children: [
          const HeaderBanner(),
          const SizedBox(height: 16),
          const CategoryChips(),
          const SizedBox(height: 12),
          Expanded(
            child: items.isEmpty
                ? const _EmptyState()
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    itemCount: items.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: 0.72,
                    ),
                    itemBuilder: (_, i) => MenuCard(item: items[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off, size: 48, color: AppColors.muted),
          SizedBox(height: 8),
          Text('Menu tidak ditemukan',
              style:
                  TextStyle(fontWeight: FontWeight.w700, color: AppColors.ink)),
          SizedBox(height: 4),
          Text('Coba kata kunci atau kategori lain.',
              style: TextStyle(color: AppColors.muted)),
        ],
      ),
    );
  }
}