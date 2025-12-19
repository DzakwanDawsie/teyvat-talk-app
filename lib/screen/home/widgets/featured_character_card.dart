import 'package:flutter/material.dart';
import 'package:teyvat_talk_app/data/model/character.dart';
import 'package:teyvat_talk_app/style/color/app_colors.dart';

/// Featured character card widget (for recent chats)
class FeaturedCharacterCard extends StatelessWidget {
  final Character character;
  final VoidCallback? onTap;
  final VoidCallback? onInfoTap;

  const FeaturedCharacterCard({
    super.key,
    required this.character,
    this.onTap,
    this.onInfoTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          // Glow effect
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: AppColors.primary.color.withAlpha(isDark ? 51 : 26),
              ),
            ),
          ),

          // Card content
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: AppColors.primary.color.withAlpha(isDark ? 51 : 26),
              border: Border.all(
                color: AppColors.primary.color.withAlpha(isDark ? 77 : 51),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                // Avatar with online indicator
                Stack(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.primary.color,
                          width: 2,
                        ),
                      ),
                      child: ClipOval(
                        child: Image.network(
                          character.avatar,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: isDark
                                  ? AppColors.inputDark.color
                                  : AppColors.inputLight.color,
                              child: Center(
                                child: Text(
                                  character.name[0],
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    color: AppColors.primary.color,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    // Online indicator
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.success.color,
                          border: Border.all(
                            color: isDark
                                ? AppColors.cardDark.color
                                : AppColors.cardLight.color,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),

                // Character info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            character.name,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'Active',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: AppColors.primary.color,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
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
                      const SizedBox(height: 4),
                      Text(
                        character.desc ?? '',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: isDark
                              ? AppColors.textSubDark.color.withAlpha(204)
                              : AppColors.textSubLight.color.withAlpha(204),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                // Info button
                IconButton(
                  onPressed: onInfoTap,
                  icon: Icon(
                    Icons.info_rounded,
                    color: AppColors.primary.color.withAlpha(179),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
