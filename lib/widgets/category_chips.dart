import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_theme.dart';
import '../data/dummy_menu.dart';
import '../providers/menu_provider.dart';

class CategoryChips extends StatelessWidget {
  const CategoryChips({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MenuProvider>();

    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: menuCategories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final name = menuCategories[i];
          final selected = provider.category == name;
          return ChoiceChip(
            label: Text(name),
            selected: selected,
            onSelected: (_) => provider.setCategory(name),
            showCheckmark: false,
            selectedColor: AppColors.forest,
            backgroundColor: AppColors.surface,
            side: BorderSide.none,
            shape: const StadiumBorder(),
            labelStyle: TextStyle(
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : AppColors.ink,
            ),
          );
        },
      ),
    );
  }
}