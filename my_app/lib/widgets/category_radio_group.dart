import 'package:flutter/material.dart';

class CategoryRadioGroup extends StatelessWidget {
  final String selectedCategory;
  final Function(String?) onChanged;

  const CategoryRadioGroup({
    super.key,
    required this.selectedCategory,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final categories = ['Electronics', 'Furniture', 'Clothing'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Category', style: TextStyle(fontSize: 16)),
        for (var category in categories)
          RadioListTile<String>(
            title: Text(category),
            value: category,
            groupValue: selectedCategory,
            onChanged: onChanged,
          ),
      ],
    );
  }
}
