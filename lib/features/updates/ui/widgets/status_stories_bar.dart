import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_clone/core/theming/colorsManager/color_manager.dart';
import 'package:whatsapp_clone/core/widgets/images/custom_smart_circle_avatar.dart';

/// Horizontal stories bar like WhatsApp Status (UI-only)
class StatusStoriesBar extends StatelessWidget {
  const StatusStoriesBar({super.key});

  @override
  Widget build(BuildContext context) {
    final items = _stories;
    return SizedBox(
      height: 130.h,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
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
          width: 80,
          height: 130.h,
          decoration: BoxDecoration(
            color: Colors.black12,
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(
              image: NetworkImage(data.image),
              fit: BoxFit.fill,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 8,
                top: 8,
                child: SmartCircleAvatar(image: data.avatarUrl, radius: 16),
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
              Positioned(
                bottom: 8,
                left: 8,
                right: 8,
                child: SizedBox(
                  width: 70,
                  child: Text(
                    data.title,
                    maxLines: 2,
                    style: const TextStyle(
                      fontSize: 12,
                      color: ColorManager.mainWhite,
                    ),
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.start,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Story {
  _Story(this.title, this.avatarUrl, this.image, {this.isMe = false});
  final String title, avatarUrl, image;
  final bool isMe;
}

final _stories = <_Story>[
  _Story(
    'Add status',
    'https://i.pravatar.cc/100?img=13',
    'https://i.pravatar.cc/100?img=33',
    isMe: true,
  ),
  _Story(
    'MariamElsayed',
    'https://i.pravatar.cc/100?img=28',
    'https://i.pravatar.cc/100?img=22',
  ),
  _Story(
    'Ahmed Mesbah',
    'https://i.pravatar.cc/100?img=15',
    'https://i.pravatar.cc/100?img=54',
  ),
  _Story(
    'Ahmed Mohamed',
    'https://i.pravatar.cc/100?img=20',
    'https://i.pravatar.cc/100?img=30',
  ),
  _Story(
    'Mohamed Ali',
    'https://i.pravatar.cc/100?img=1',
    'https://i.pravatar.cc/100?img=17',
  ),
];
