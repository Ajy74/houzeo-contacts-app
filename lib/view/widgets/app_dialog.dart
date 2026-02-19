import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

class AppDialog {
  static Future<bool?> confirm(
    BuildContext context, {
    required String title,
    required String message,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title:Text(title, style: const TextStyle(color: AppColors.primary)),
        content: Text(message),
        backgroundColor: AppColors.background,
        insetPadding: .symmetric(
          horizontal: AppSpacing.sm
        ),
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppSpacing.md),
          side: const BorderSide(
            color: AppColors.primary,
            width: 1.5,          
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel", style: TextStyle(color: AppColors.black)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Yes", style: TextStyle(color: AppColors.danger)),
          ),
        ],
      ),
    );
  }
}
