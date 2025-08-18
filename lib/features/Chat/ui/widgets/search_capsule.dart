import 'package:flutter/material.dart';

/// Rounded search bar used on top (Styled via Theme)
class SearchCapsule extends StatelessWidget {
  const SearchCapsule({super.key, required this.hint});

  final String hint;

  @override
  Widget build(BuildContext context) {
    // Pull colors and text styles from the theme to auto-switch with system mode
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
      child: TextField(
        readOnly: true,
        decoration: InputDecoration(
          // Let InputDecorationTheme provide defaults; only override what's needed
          hintText: hint,
          prefixIcon: const Icon(Icons.search),

          // Use themed fill & border to adapt to light/dark
          filled: true,
          fillColor:
              theme.inputDecorationTheme.fillColor ?? scheme.surfaceContainerHighest,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
        // Style derives from theme.textTheme to adapt automatically
        style: theme.textTheme.bodyMedium,
      ),
    );
  }
}
