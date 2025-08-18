import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/helpers/dimensions/dimensions.dart';
import 'package:whatsapp_clone/core/helpers/responsive/spacing.dart';

class Composer extends StatelessWidget {
  const Composer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final border = OutlineInputBorder(
      borderSide: BorderSide(color: scheme.outlineVariant),
      borderRadius: BorderRadius.circular(28),
    );

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          kSpacingSmall,
          kSpacingSmall,
          kSpacingSmall,
          kSpacingSmall,
        ),
        child: Row(
          children: [
            // Input (no logic)
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  isDense: true,
                  hintText: 'Message',
                  filled: true,
                  fillColor: scheme.surface,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: kSpacingSmall + 2,
                    vertical: kSpacingSmall + 2,
                  ),
                  enabledBorder: border,
                  focusedBorder: border,
                  prefixIcon: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 6),
                    child: Icon(Icons.emoji_emotions_outlined),
                  ),
                  prefixIconConstraints: const BoxConstraints(
                    minWidth: 40,
                    minHeight: 40,
                  ),
                  suffixIcon: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.attach_file),
                      SizedBox(width: 10),
                      Icon(Icons.camera_alt_outlined),
                      SizedBox(width: 8),
                    ],
                  ),
                ),
              ),
            ),
            horizontalSpacing(kSpacingSmall),
            // Mic button
            SizedBox(
              width: 44,
              height: 44,
              child: FloatingActionButton(
                heroTag:
                    'chat_details_mic_fab', // unique hero tag within this route
                onPressed: () {},
                elevation: 0,
                child: const Icon(Icons.mic),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
