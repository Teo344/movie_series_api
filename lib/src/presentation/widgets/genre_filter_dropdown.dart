import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class GenreFilterDropdown extends StatelessWidget {
  final List<String> genres;
  final String? selected;
  final ValueChanged<String> onChanged;

  const GenreFilterDropdown({
    super.key,
    required this.genres,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: selected,
      isExpanded: true,
      dropdownColor: AppColors.surface,
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
      icon: const Icon(Icons.arrow_drop_down, color: AppColors.primary),
      decoration: const InputDecoration(
        labelText: 'Filtrar por género',
        labelStyle: TextStyle(color: AppColors.textSecondary),
      ),
      items: genres
          .map(
            (g) => DropdownMenuItem(
              value: g,
              child: Text(g),
            ),
          )
          .toList(),
      onChanged: (value) {
        if (value != null) onChanged(value);
      },
    );
  }
}
