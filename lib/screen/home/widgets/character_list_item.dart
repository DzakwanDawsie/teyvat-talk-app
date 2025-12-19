import 'package:flutter/material.dart';
import 'package:teyvat_talk_app/data/model/character.dart';
import 'package:teyvat_talk_app/style/color/app_colors.dart';

/// Character list item widget
class CharacterListItem extends StatelessWidget {
  final Character character;
  final VoidCallback? onTap;
  final VoidCallback? onChatTap;

  const CharacterListItem({
    super.key,
    required this.character,
    this.onTap,
    this.onChatTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Material(
      color: isDark ? AppColors.cardDark.color : AppColors.cardLight.color,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.transparent, width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(13),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              // Avatar
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDark
                      ? AppColors.inputDark.color
                      : AppColors.inputLight.color,
                ),
                child: ClipOval(
                  child: Image.network(
                    character.avatar,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Text(
                          character.name[0],
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: AppColors.primary.color,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Name and info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      character.name,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${character.region} • ${character.element}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isDark
                            ? AppColors.textSubDark.color
                            : AppColors.textSubLight.color,
                      ),
                    ),
                  ],
                ),
              ),

              // Chat button
              InkWell(
                onTap: onChatTap,
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isDark
                        ? AppColors.inputDark.color.withAlpha(128)
                        : AppColors.inputLight.color,
                  ),
                  child: Icon(
                    Icons.chat_bubble_outline_rounded,
                    size: 18,
                    color: isDark
                        ? AppColors.textSubDark.color
                        : AppColors.textSubLight.color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
