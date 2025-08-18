import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/di/dependency_injection.dart';
import 'package:whatsapp_clone/core/helpers/dimensions/dimensions.dart';
import 'package:whatsapp_clone/core/helpers/responsive/spacing.dart';
import 'package:whatsapp_clone/core/logic/theming/change_theming_cubit.dart';
import 'package:whatsapp_clone/core/theming/colorsManager/color_manager.dart';
import 'package:whatsapp_clone/features/Chat/data/model/chat_item.dart';
import 'package:whatsapp_clone/features/Chat/ui/widgets/chat_tile.dart';
import 'package:whatsapp_clone/features/Chat/ui/widgets/search_capsule.dart';

/// Chats screen layout (UI-only)
class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = mockChats;
    final isDarkMode = getIt<ChangeThemingCubit>().state.isDarkMode;
    return Scaffold(
      appBar: AppBar(
        // WhatsApp brand title
        title: Text(
          'WhatsApp',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: isDarkMode ? ColorManager.mainWhite : ColorManager.waGreen,
          ),
        ),
        actions: [
          Icon(
            Icons.camera_alt_outlined,
            color: isDarkMode ? ColorManager.mainWhite : ColorManager.mainBlack,
          ),
          horizontalSpacing(kSpacingMedium),
          Icon(
            Icons.more_vert,
            color: isDarkMode ? ColorManager.mainWhite : ColorManager.mainBlack,
          ),
          horizontalSpacing(kSpacingSmall),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        // Plus bubble (UI-only)
        backgroundColor: ColorManager.waGreen,
        onPressed: () {},
        child: Icon(
          Icons.add,
          color: isDarkMode ? ColorManager.mainBlack : ColorManager.mainWhite,
        ),
      ),

      body: Column(
        children: [
          SearchCapsule(
            hint: 'Ask Meta AI or Search',
            color: isDarkMode
                ? ColorManager.lightGrayColor
                : ColorManager.grayColor,
            backgroundColor: isDarkMode
                ? ColorManager.darkGrayColor
                : ColorManager.secondWhite,
          ),

          verticalSpacing(kSpacingMedium),
          Expanded(
            // Chat list mimicking screenshot
            child: ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, _) => verticalSpacing(0),
              itemBuilder: (_, i) => ChatTile(
                item: items[i],
                color: isDarkMode
                    ? ColorManager.grayColor
                    : ColorManager.mainBlack,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
