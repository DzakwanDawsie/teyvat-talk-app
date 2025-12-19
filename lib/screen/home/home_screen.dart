import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:teyvat_talk_app/data/model/character.dart';
import 'package:teyvat_talk_app/provider/character_provider.dart';
import 'package:teyvat_talk_app/provider/meta_provider.dart';
import 'package:teyvat_talk_app/screen/home/widgets/character_list_item.dart';
import 'package:teyvat_talk_app/screen/home/widgets/featured_character_card.dart';
import 'package:teyvat_talk_app/screen/home/widgets/filter_chip.dart' as custom;
import 'package:teyvat_talk_app/static/api_state.dart';
import 'package:teyvat_talk_app/style/color/app_colors.dart';

/// Home screen - Character list
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = '';
  String _selectedRegion = 'All';

  @override
  void initState() {
    super.initState();
    // Fetch data on init
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadInitialData();
    });
  }

  Future<void> _loadInitialData() async {
    final characterProvider = context.read<CharacterProvider>();
    final metaProvider = context.read<MetaProvider>();

    // Fetch regions and characters in parallel
    await Future.wait([
      metaProvider.fetchRegions(),
      characterProvider.fetchCharacters(),
      characterProvider.fetchFeaturedCharacter(),
    ]);
  }

  void _navigateToChat(Character character) {
    Navigator.pushNamed(context, '/chat', arguments: character);
  }

  void _navigateToProfile(Character character) {
    Navigator.pushNamed(context, '/profile', arguments: character);
  }

  void _onSearchChanged(String value) {
    setState(() => _searchQuery = value);
    if (value.isNotEmpty) {
      context.read<CharacterProvider>().searchCharacters(value);
    } else {
      context.read<CharacterProvider>().clearSearch();
    }
  }

  void _onRegionSelected(String region) {
    setState(() => _selectedRegion = region);
    context.read<CharacterProvider>().filterByRegion(region);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Main content
            Column(
              children: [
                // Header section
                _buildHeader(theme, isDark),

                // Character list
                Expanded(
                  child: Consumer<CharacterProvider>(
                    builder: (context, provider, child) {
                      return _buildContent(theme, isDark, provider);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(
    ThemeData theme,
    bool isDark,
    CharacterProvider provider,
  ) {
    // Determine which state to show
    final state = _searchQuery.isNotEmpty
        ? provider.searchState
        : provider.listState;

    if (state is ApiLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is ApiError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 48,
              color: isDark ? Colors.grey.shade600 : Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'Failed to load characters',
              style: theme.textTheme.titleMedium?.copyWith(
                color: isDark
                    ? AppColors.textSubDark.color
                    : AppColors.textSubLight.color,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              state.message,
              style: theme.textTheme.bodySmall?.copyWith(
                color: isDark ? Colors.grey.shade500 : Colors.grey.shade400,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadInitialData,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (state is ApiEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 48,
              color: isDark ? Colors.grey.shade600 : Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'No characters found',
              style: theme.textTheme.titleMedium?.copyWith(
                color: isDark
                    ? AppColors.textSubDark.color
                    : AppColors.textSubLight.color,
              ),
            ),
          ],
        ),
      );
    }

    // Get characters from appropriate state
    final characters = state is CharacterListSuccess
        ? state.characters
        : provider.characters;

    return RefreshIndicator(
      onRefresh: _loadInitialData,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
        children: [
          // Recents section (featured character)
          if (provider.featuredCharacter != null && _searchQuery.isEmpty) ...[
            _buildSectionTitle('Recents'),
            const SizedBox(height: 12),
            FeaturedCharacterCard(
              character: provider.featuredCharacter!,
              onTap: () => _navigateToChat(provider.featuredCharacter!),
              onInfoTap: () => _navigateToProfile(provider.featuredCharacter!),
            ),
            const SizedBox(height: 24),
          ],

          // All Characters section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSectionTitle(
                _searchQuery.isNotEmpty ? 'Search Results' : 'All Characters',
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey.shade800 : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '${characters.length}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: isDark
                        ? AppColors.textSubDark.color
                        : AppColors.textSubLight.color,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Character list
          ...characters.map(
            (character) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: CharacterListItem(
                character: character,
                onTap: () => _navigateToProfile(character),
                onChatTap: () => _navigateToChat(character),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, bool isDark) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.backgroundDark.color
            : AppColors.backgroundLight.color,
        border: Border(
          bottom: BorderSide(
            color: isDark ? Colors.grey.shade800 : Colors.grey.shade200,
            width: 1,
          ),
        ),
      ),
      child: Column(
        children: [
          // App title row
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                // App logo
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: isDark ? Colors.grey.shade700 : Colors.grey.shade200,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/icon/app_icon.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Teyvat Talk',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "Talk with Genshin's characters",
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isDark
                            ? AppColors.textSubDark.color
                            : AppColors.textSubLight.color,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    // Settings action
                  },
                  icon: Icon(
                    Icons.settings_rounded,
                    color: isDark
                        ? AppColors.textSubDark.color
                        : AppColors.textSubLight.color,
                  ),
                ),
              ],
            ),
          ),

          // Search field
          TextField(
            onChanged: _onSearchChanged,
            decoration: InputDecoration(
              hintText: 'Search character...',
              hintStyle: TextStyle(
                color: isDark ? Colors.grey.shade500 : Colors.grey.shade400,
              ),
              prefixIcon: Icon(
                Icons.search_rounded,
                color: isDark
                    ? AppColors.textSubDark.color
                    : AppColors.textSubLight.color,
              ),
              filled: true,
              fillColor: isDark
                  ? AppColors.inputDark.color
                  : AppColors.inputLight.color,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Filter chips
          Consumer<MetaProvider>(
            builder: (context, metaProvider, child) {
              final regions = metaProvider.regionsWithAll;

              // Show loading or error state
              if (metaProvider.regionsState is ApiLoading) {
                return const SizedBox(
                  height: 32,
                  child: Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                );
              }

              return SizedBox(
                height: 32,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: regions.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final region = regions[index];
                    return custom.FilterChip(
                      label: region,
                      isSelected: _selectedRegion == region,
                      onTap: () => _onRegionSelected(region),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Text(
      title.toUpperCase(),
      style: theme.textTheme.labelSmall?.copyWith(
        color: isDark
            ? AppColors.textSubDark.color
            : AppColors.textSubLight.color,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.2,
      ),
    );
  }
}
