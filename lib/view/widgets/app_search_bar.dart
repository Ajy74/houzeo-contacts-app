import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import 'custom_text_field.dart';

class AppSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final Function(String) onChanged;
  final String hint;

  const AppSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
    this.hint = "Search contacts...",
  });

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      onChanged: onChanged,
      hint: hint,
      contentPadding: const .symmetric(vertical: 0),
      prefixIcon: Icon(Icons.search, color: AppColors.black.withValues(alpha: .6),),
    );
  }
}
