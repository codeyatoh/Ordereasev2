import 'package:flutter/material.dart';
import 'package:orderease/theme/app_theme.dart';

class CategoryChips extends StatefulWidget {
  final List<String> categories;
  final Function(String) onSelect;

  const CategoryChips({
    super.key,
    required this.categories,
    required this.onSelect,
  });

  @override
  State<CategoryChips> createState() => _CategoryChipsState();
}

class _CategoryChipsState extends State<CategoryChips> {
  String _selectedCategory = 'All';

  void _handleSelect(String category) {
    setState(() {
      _selectedCategory = category;
    });
    widget.onSelect(category);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        children: widget.categories.map((category) {
          final isSelected = _selectedCategory == category;
          return GestureDetector(
            onTap: () => _handleSelect(category),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: AppTheme.neumorphicDecoration(
                isPressed: isSelected,
                borderRadius: 30,
              ),
              child: Text(
                category,
                style: AppTheme.textStyle.copyWith(
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  color: AppTheme.primary,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
