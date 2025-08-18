import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/helpers/dimensions/dimensions.dart';

class DayChip extends StatelessWidget {
  const DayChip({super.key, required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: kSpacingSmall + 2),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: kSpacingSmall,
            vertical: kSpacingSmall,
          ),
          decoration: BoxDecoration(
            color: scheme.primary.withOpacity(.08),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(label, style: theme.textTheme.labelSmall),
        ),
      ),
    );
  }
}
