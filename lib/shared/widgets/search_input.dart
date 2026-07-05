import 'package:flutter/material.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';

/// Search input matching Stitch "paper-input" design.
/// Bottom border focus animation, large search icon.
class SearchInput extends StatelessWidget {
  const SearchInput({
    super.key,
    this.controller,
    this.hintText = 'Search notebooks, notes, or tags...',
    this.onChanged,
    this.onSubmitted,
    this.autofocus = false,
  });

  final TextEditingController? controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return TextField(
      controller: controller,
      autofocus: autofocus,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      style: AppTypography.headlineMd.copyWith(
        color: colorScheme.onSurface,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppTypography.headlineMd.copyWith(
          color: colorScheme.outlineVariant,
        ),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(right: AppSpacing.md),
          child: Icon(
            Icons.search,
            size: 28,
            color: colorScheme.outline,
          ),
        ),
        prefixIconConstraints: const BoxConstraints(
          minWidth: 64,
          minHeight: 48,
        ),
        border: InputBorder.none,
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: colorScheme.outlineVariant,
            width: 1,
          ),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: colorScheme.primary,
            width: 2,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: AppSpacing.lg,
        ),
      ),
    );
  }
}
