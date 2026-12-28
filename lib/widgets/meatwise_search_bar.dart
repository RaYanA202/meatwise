import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Search bar Beranda: #161619, border #2A2A2F, radius 14, tombol clear (X).
class MeatWiseSearchBar extends StatelessWidget {
  const MeatWiseSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onClear,
    this.focusNode,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      style: AppTextStyles.body,
      cursorColor: AppColors.accentCream,
      decoration: InputDecoration(
        hintText: 'Cari resep, potongan, atau bahan...',
        prefixIcon: const Padding(
          padding: EdgeInsets.only(left: 14, right: 10),
          child: Icon(
            LucideIcons.search,
            size: 19,
            color: AppColors.textSecondary,
          ),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0),
        suffixIcon: ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          builder: (context, value, _) {
            if (value.text.isEmpty) return const SizedBox.shrink();
            return IconButton(
              tooltip: 'Hapus pencarian',
              onPressed: onClear,
              icon: const Icon(
                LucideIcons.x,
                size: 18,
                color: AppColors.textSecondary,
              ),
            );
          },
        ),
      ),
    );
  }
}
