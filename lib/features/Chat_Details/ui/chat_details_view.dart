import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/helpers/dimensions/dimensions.dart';
import 'package:whatsapp_clone/core/helpers/responsive/spacing.dart';
import 'package:whatsapp_clone/features/Chat_Details/ui/widgets/composer.dart';
import 'package:whatsapp_clone/features/Chat_Details/ui/widgets/day_chip.dart';
import 'package:whatsapp_clone/features/Chat_Details/ui/widgets/document_bubble.dart';
import 'package:whatsapp_clone/features/Chat_Details/ui/widgets/message_bubble.dart';

/// Chat details screen (UI-only, fully theme-driven)
class ChatDetailsView extends StatelessWidget {
  const ChatDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      // App bar colors & typography come from AppBarTheme / ColorScheme
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            // Avatar mimic (letters) - uses themed colors
            CircleAvatar(
              radius: 18,
              backgroundColor: theme.cardColor,
              child: Text(
                'MC',
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: scheme.onSurface,
                ),
              ),
            ),
            horizontalSpacing(kSpacingMedium),
            // Title + subtitle use textTheme
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '+20 12 75255150',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium,
                  ),
                  verticalSpacing(2),
                  Text(
                    'online',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: scheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          Icon(
            Icons.videocam_outlined,
            color: theme.appBarTheme.iconTheme?.color,
          ),
          horizontalSpacing(kSpacingMedium),
          Icon(Icons.call_outlined, color: theme.appBarTheme.iconTheme?.color),
          horizontalSpacing(kSpacingMedium),
          Icon(Icons.more_vert, color: theme.appBarTheme.iconTheme?.color),
          horizontalSpacing(kSpacingSmall),
        ],
      ),

      body: Column(
        children: [
          // Subtle divider that adapts to theme
          Container(height: .4, color: theme.dividerColor),

          // Messages list
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: kSpacingSmall),
              children: [
                // Outgoing
                MessageBubble.outgoing(text: 'Okay', time: '16:41'),
                MessageBubble.outgoing(
                  text: 'Can you send me the LinkedIn profile',
                  time: '16:42',
                ),

                // Incoming with link style
                MessageBubble.incoming(
                  text: 'https://www.medicool.com/',
                  time: '16:48',
                  textStyleOverride: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.primary, // link color from scheme
                    decoration: TextDecoration.underline,
                  ),
                ),

                MessageBubble.outgoing(
                  text: 'Thank you',
                  time: '17:09',
                ),

                // Day chip
                const DayChip(label: '18 April 2024'),

                // Incoming "document" bubble (UI-only)
                DocumentBubble.incoming(
                  fileName: 'Hussein_Mohamed.pdf',
                  meta: '1 page · 106 kB · PDF',
                  time: '13:09',
                ),

                // Day chip
                const DayChip(label: '30 April 2024'),

                MessageBubble.incoming(
                  text:
                      'Dear Hussien,\nWe hope this message find you well,'
                      '\nThank you so much for your interest in applying'
                      'in Mediconsult and taking the time to interview with us.'
                      '\nWe wanted to send our sincerest apologies for'
                      ' the outcome of the interview.\nAfter careful '
                      'consideration we decided to move forward with another'
                      ' candidate. We genuinely appreciate the effort you put'
                      ' into the interview process. Your skills and experience'
                      'are impressive, and we would like to keep your CV in our'
                      ' records for future opportunities that matches your'
                      ' profile.\nWe wish you all the best in your job'
                      ' search and future endeavors.\n\nBest regards,',

                  time: '11:25',
                ),
              ],
            ),
          ),

          // Composer (visual only)
          const Composer(),
        ],
      ),
    );
  }
}
