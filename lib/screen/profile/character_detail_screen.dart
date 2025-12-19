import 'package:flutter/material.dart';
import 'package:teyvat_talk_app/data/model/character.dart';
import 'package:teyvat_talk_app/data/mock_data.dart';
import 'package:teyvat_talk_app/style/color/app_colors.dart';

/// Character detail/profile screen
class CharacterDetailScreen extends StatefulWidget {
  const CharacterDetailScreen({super.key});

  @override
  State<CharacterDetailScreen> createState() => _CharacterDetailScreenState();
}

class _CharacterDetailScreenState extends State<CharacterDetailScreen> {
  late Character _character;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args is Character) {
        _character = args;
      } else {
        _character = MockData.featuredCharacter;
      }
      _initialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final mediaQuery = MediaQuery.of(context);

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Main content
            Column(
              children: [
                // Header
                _buildHeader(theme, isDark),

                // Content
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 120),
                    children: [
                      // Avatar section
                      _buildAvatarSection(theme, isDark),
                      const SizedBox(height: 24),

                      // Info chips
                      _buildInfoChips(theme, isDark),
                      const SizedBox(height: 24),

                      // About card
                      _buildAboutCard(theme, isDark),
                      const SizedBox(height: 16),

                      // Character stories card
                      if (_character.characterStory1?.isNotEmpty == true)
                        _buildStoriesCard(theme, isDark),
                      const SizedBox(height: 16),

                      // Conversation tips card
                      _buildTipsCard(theme, isDark),
                    ],
                  ),
                ),
              ],
            ),

            // Bottom action buttons
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: _buildBottomActions(theme, isDark, mediaQuery),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, bool isDark) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.backgroundDark.color.withAlpha(204)
            : AppColors.backgroundLight.color.withAlpha(204),
        border: Border(
          bottom: BorderSide(
            color: isDark ? Colors.grey.shade800 : Colors.grey.shade200,
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              Icons.arrow_back_rounded,
              color: isDark ? Colors.grey.shade300 : Colors.grey.shade600,
            ),
          ),
          Text(
            'Character Info',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.more_vert_rounded,
              color: isDark ? Colors.grey.shade300 : Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarSection(ThemeData theme, bool isDark) {
    return Column(
      children: [
        // Avatar with glow
        Stack(
          alignment: Alignment.center,
          children: [
            // Glow effect
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.color.withAlpha(51),
                    blurRadius: 40,
                    spreadRadius: 10,
                  ),
                ],
              ),
            ),
            // Avatar
            Container(
              width: 128,
              height: 128,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isDark
                      ? AppColors.surfaceDark.color
                      : AppColors.surfaceLight.color,
                  width: 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(51),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.network(
                  _character.picture,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: const Color(0xFFFFE4C4),
                      child: Center(
                        child: Text(
                          _character.name[0],
                          style: theme.textTheme.displayMedium?.copyWith(
                            color: AppColors.primary.color,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            // Element icon
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.surfaceDark.color
                      : AppColors.surfaceLight.color,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isDark ? Colors.grey.shade700 : Colors.grey.shade100,
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(26),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  _getElementIcon(_character.element),
                  color: _getElementColor(_character.element),
                  size: 20,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Name
        Text(
          _character.name,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),

        // Region and element
        Text(
          '${_character.region} • ${_character.element}',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: isDark
                ? AppColors.textSubDark.color
                : AppColors.textSubLight.color,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoChips(ThemeData theme, bool isDark) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 12,
      runSpacing: 8,
      children: [
        // Stars chip (use quality from API)
        _buildChip(
          icon: Icons.star_rounded,
          label: _character.quality,
          iconColor: Colors.yellow.shade700,
          bgColor: isDark
              ? Colors.yellow.shade900.withAlpha(77)
              : Colors.yellow.shade100,
          borderColor: isDark
              ? Colors.yellow.shade800.withAlpha(128)
              : Colors.yellow.shade200,
          textColor: isDark ? Colors.yellow.shade400 : Colors.yellow.shade700,
        ),
        // Weapon chip
        _buildChip(
          icon: _getWeaponIcon(_character.weapon),
          label: _character.weapon,
          iconColor: Colors.purple.shade600,
          bgColor: isDark
              ? Colors.purple.shade900.withAlpha(77)
              : Colors.purple.shade100,
          borderColor: isDark
              ? Colors.purple.shade800.withAlpha(128)
              : Colors.purple.shade200,
          textColor: isDark ? Colors.purple.shade400 : Colors.purple.shade700,
        ),
        // Element chip
        _buildChip(
          icon: _getElementIcon(_character.element),
          label: _character.element,
          iconColor: _getElementColor(_character.element),
          bgColor: isDark
              ? Colors.amber.shade900.withAlpha(77)
              : Colors.amber.shade100,
          borderColor: isDark
              ? Colors.amber.shade800.withAlpha(128)
              : Colors.amber.shade200,
          textColor: isDark ? Colors.amber.shade400 : Colors.amber.shade700,
        ),
        // Region chip
        _buildChip(
          icon: Icons.location_on_rounded,
          label: _character.region,
          iconColor: Colors.blue.shade600,
          bgColor: isDark
              ? Colors.blue.shade900.withAlpha(77)
              : Colors.blue.shade100,
          borderColor: isDark
              ? Colors.blue.shade800.withAlpha(128)
              : Colors.blue.shade200,
          textColor: isDark ? Colors.blue.shade400 : Colors.blue.shade700,
        ),
      ],
    );
  }

  IconData _getWeaponIcon(String weapon) {
    switch (weapon.toLowerCase()) {
      case 'sword':
        return Icons.content_cut_rounded;
      case 'claymore':
        return Icons.gavel_rounded;
      case 'polearm':
        return Icons.sports_martial_arts;
      case 'bow':
        return Icons.gps_fixed_rounded;
      case 'catalyst':
        return Icons.auto_awesome_rounded;
      default:
        return Icons.shield_rounded;
    }
  }

  IconData _getElementIcon(String element) {
    switch (element.toLowerCase()) {
      case 'pyro':
        return Icons.local_fire_department_rounded;
      case 'hydro':
        return Icons.water_drop_rounded;
      case 'electro':
        return Icons.flash_on_rounded;
      case 'cryo':
        return Icons.ac_unit_rounded;
      case 'dendro':
        return Icons.eco_rounded;
      case 'anemo':
        return Icons.air_rounded;
      case 'geo':
        return Icons.landscape_rounded;
      default:
        return Icons.help_rounded;
    }
  }

  Color _getElementColor(String element) {
    switch (element.toLowerCase()) {
      case 'pyro':
        return Colors.red.shade600;
      case 'hydro':
        return Colors.blue.shade600;
      case 'electro':
        return Colors.purple.shade600;
      case 'cryo':
        return Colors.cyan.shade600;
      case 'dendro':
        return Colors.green.shade600;
      case 'anemo':
        return Colors.teal.shade600;
      case 'geo':
        return AppColors.geoElement.color;
      default:
        return Colors.grey.shade600;
    }
  }

  Widget _buildChip({
    required IconData icon,
    required String label,
    required Color iconColor,
    required Color bgColor,
    required Color borderColor,
    required Color textColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: iconColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutCard(ThemeData theme, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.surfaceDark.color
            : AppColors.surfaceLight.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.grey.shade800 : Colors.grey.shade200,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(13),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.person_rounded,
                color: AppColors.primary.color,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'About',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _character.longDesc ?? _character.desc ?? '',
            style: theme.textTheme.bodySmall?.copyWith(
              color: isDark
                  ? AppColors.textSubDark.color
                  : AppColors.textSubLight.color,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoriesCard(ThemeData theme, bool isDark) {
    // Collect all non-empty stories
    final stories = <String>[];
    if (_character.characterStory1?.isNotEmpty == true) {
      stories.add(_character.characterStory1!);
    }
    if (_character.characterStory2?.isNotEmpty == true) {
      stories.add(_character.characterStory2!);
    }
    if (_character.characterStory3?.isNotEmpty == true) {
      stories.add(_character.characterStory3!);
    }

    if (stories.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.surfaceDark.color
            : AppColors.surfaceLight.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.grey.shade800 : Colors.grey.shade200,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(13),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.auto_stories_rounded,
                color: AppColors.primary.color,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Character Story',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Show first story only to keep it concise
          Text(
            stories.first,
            style: theme.textTheme.bodySmall?.copyWith(
              color: isDark
                  ? AppColors.textSubDark.color
                  : AppColors.textSubLight.color,
              height: 1.6,
            ),
            maxLines: 8,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildTipsCard(ThemeData theme, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [
                  Colors.indigo.shade900.withAlpha(51),
                  Colors.purple.shade900.withAlpha(51),
                ]
              : [Colors.indigo.shade50, Colors.purple.shade50],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark
              ? Colors.indigo.shade800.withAlpha(77)
              : Colors.indigo.shade100,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(13),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.lightbulb_rounded,
                color: isDark ? Colors.indigo.shade400 : Colors.indigo.shade500,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Conversation Tips',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? Colors.indigo.shade200
                      : Colors.indigo.shade900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '"Ask ${_character.name} about his region or for a short poem. He enjoys discussing alchemy and the nature of life."',
            style: theme.textTheme.bodySmall?.copyWith(
              fontStyle: FontStyle.italic,
              color: isDark
                  ? AppColors.textSubDark.color
                  : AppColors.textSubLight.color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActions(
    ThemeData theme,
    bool isDark,
    MediaQueryData mediaQuery,
  ) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 40, 16, 16 + mediaQuery.padding.bottom),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            (isDark
                    ? AppColors.backgroundDark.color
                    : AppColors.backgroundLight.color)
                .withAlpha(0),
            isDark
                ? AppColors.backgroundDark.color
                : AppColors.backgroundLight.color,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Row(
        children: [
          // Like button
          Expanded(
            child: Material(
              color: isDark
                  ? AppColors.surfaceDark.color
                  : AppColors.surfaceLight.color,
              borderRadius: BorderRadius.circular(12),
              child: InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isDark
                          ? Colors.grey.shade700
                          : Colors.grey.shade200,
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(26),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.favorite_border_rounded,
                        size: 20,
                        color: isDark
                            ? AppColors.textMainDark.color
                            : AppColors.textMainLight.color,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Like',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Start Chat button
          Expanded(
            flex: 2,
            child: Material(
              color: AppColors.primary.color,
              borderRadius: BorderRadius.circular(12),
              child: InkWell(
                onTap: () {
                  Navigator.pushNamed(context, '/chat', arguments: _character);
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.color.withAlpha(77),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.chat_bubble_outline_rounded,
                        size: 20,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Start Chat',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
