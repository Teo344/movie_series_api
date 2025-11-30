import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SearchInput extends StatelessWidget {
  final ValueChanged<String>? onChanged;
  final String hintText;

  const SearchInput({
    super.key,
    required this.onChanged,
    this.hintText = 'Buscar película...',
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      style: const TextStyle(color: AppColors.textPrimary),
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.search, color: AppColors.primary),
        hintText: hintText,
      ),
    );
  }
}
