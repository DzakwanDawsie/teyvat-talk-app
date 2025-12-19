import 'package:teyvat_talk_app/data/model/character.dart';

/// Mock data for the app (fallback when API is unavailable)
class MockData {
  /// Featured character (Albedo)
  static const Character featuredCharacter = Character(
    name: 'Albedo',
    quality: '5 Stars',
    element: 'Geo',
    weapon: 'Sword',
    region: 'Mondstadt',
    model: 'Medium Male',
    picture: 'https://sunderarmor.com/GENSHIN/Characters/1/Albedo.png',
    greetings:
        "Hello, I'm Albedo, Chief Alchemist of the Knights of Favonius. It's a pleasure to meet someone with such curiosity. Shall we explore the mysteries of alchemy together?",
    characterDetails:
        'A genius known as the Kreideprinz, he is the Chief Alchemist and Captain of the Investigation Team of the Knights of Favonius.',
  );

  /// List of all characters (fallback)
  static const List<Character> characters = [
    featuredCharacter,
    Character(
      name: 'Alhaitham',
      quality: '5 Stars',
      element: 'Dendro',
      weapon: 'Sword',
      region: 'Sumeru',
      picture: 'https://sunderarmor.com/GENSHIN/Characters/1/Alhaitham.png',
      greetings: 'Greetings. I am Alhaitham, a scribe of the Akademiya.',
    ),
    Character(
      name: 'Amber',
      quality: '4 Stars',
      element: 'Pyro',
      weapon: 'Bow',
      region: 'Mondstadt',
      picture: 'https://sunderarmor.com/GENSHIN/Characters/1/Amber.png',
      greetings: 'Hey there! I\'m Amber, Outrider for the Knights of Favonius!',
    ),
    Character(
      name: 'Barbara',
      quality: '4 Stars',
      element: 'Hydro',
      weapon: 'Catalyst',
      region: 'Mondstadt',
      picture: 'https://sunderarmor.com/GENSHIN/Characters/1/Barbara.png',
      greetings:
          'Hi there! I\'m Barbara, a deaconess at the Church of Favonius.',
    ),
  ];

  /// List of available regions for filtering
  static const List<String> regions = [
    'All',
    'Mondstadt',
    'Liyue',
    'Inazuma',
    'Sumeru',
    'Fontaine',
    'Natlan',
    'Snezhnaya',
  ];

  /// Get character by name
  static Character? getCharacterByName(String name) {
    try {
      return characters.firstWhere(
        (c) => c.name.toLowerCase() == name.toLowerCase(),
      );
    } catch (_) {
      return null;
    }
  }

  /// Filter characters by region
  static List<Character> filterByRegion(String region) {
    if (region == 'All') return characters;
    return characters.where((c) => c.region == region).toList();
  }

  /// Search characters by name
  static List<Character> searchByName(String query) {
    if (query.isEmpty) return characters;
    return characters
        .where((c) => c.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}
