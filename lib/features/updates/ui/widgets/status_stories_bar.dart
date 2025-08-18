import 'package:flutter/material.dart';

/// Horizontal stories bar like WhatsApp Status (UI-only)
class StatusStoriesBar extends StatelessWidget {
  const StatusStoriesBar({super.key});

  @override
  Widget build(BuildContext context) {
    final items = _stories;
    return SizedBox(
      height: 110,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) => _StoryCard(data: items[i]),
      ),
    );
  }
}

class _StoryCard extends StatelessWidget {
  const _StoryCard({required this.data});
  final _Story data;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Rounded rectangle with avatar at top-left (WhatsApp style)
        Container(
          width: 70,
          height: 88,
          decoration: BoxDecoration(
            color: Colors.black12.withOpacity(.06),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 8,
                top: 8,
                child: CircleAvatar(
                  radius: 16,
                  backgroundImage: NetworkImage(data.avatarUrl),
                ),
              ),
              // green plus for "Add status"
              if (data.isMe)
                Positioned(
                  left: 30,
                  top: 24,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: const BoxDecoration(
                      color: Color(0xFF25D366),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add, size: 14, color: Colors.white),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: 70,
          child: Text(
            data.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

class _Story {
  final String title, avatarUrl;
  final bool isMe;
  _Story(this.title, this.avatarUrl, {this.isMe = false});
}

final _stories = <_Story>[
  _Story('Add status', 'https://i.pravatar.cc/100?img=13', isMe: true),
  _Story('MariamElsayed', 'https://i.pravatar.cc/100?img=28'),
  _Story('Ahmed Mesbah', 'https://i.pravatar.cc/100?img=15'),
  _Story('Ahmed سند', 'https://i.pravatar.cc/100?img=20'),
  _Story('B...', 'https://i.pravatar.cc/100?img=1'),
];
