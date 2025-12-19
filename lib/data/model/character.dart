/// Represents a Genshin Impact character
class Character {
  final String name;
  final String quality;
  final String element;
  final String weapon;
  final String region;
  final String? model;
  final String? personality;
  final String? appearance;
  final String? officialIntroduction;
  final String? characterDetails;
  final String? characterStory1;
  final String? characterStory2;
  final String? characterStory3;
  final String? characterStory4;
  final String? characterStory5;
  final String? vision;
  final String picture;
  final String? greetings;

  const Character({
    required this.name,
    required this.quality,
    required this.element,
    required this.weapon,
    required this.region,
    this.model,
    this.personality,
    this.appearance,
    this.officialIntroduction,
    this.characterDetails,
    this.characterStory1,
    this.characterStory2,
    this.characterStory3,
    this.characterStory4,
    this.characterStory5,
    this.vision,
    required this.picture,
    this.greetings,
  });

  /// Get ID from name (lowercase, no spaces)
  String get id => name.toLowerCase().replaceAll(' ', '_');

  /// Get avatar URL (same as picture)
  String get avatar => picture;

  /// Get description from greetings or character details
  String? get desc =>
      greetings?.isNotEmpty == true ? greetings : characterDetails;

  /// Get long description from character details
  String? get longDesc =>
      characterDetails?.isNotEmpty == true ? characterDetails : greetings;

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      name: json['name'] as String,
      quality: json['quality'] as String? ?? '4 Stars',
      element: json['element'] as String? ?? 'Unknown',
      weapon: json['weapon'] as String? ?? 'Unknown',
      region: json['region'] as String? ?? 'Unknown',
      model: json['model'] as String?,
      personality: json['personality'] as String?,
      appearance: json['appearance'] as String?,
      officialIntroduction: json['official introduction'] as String?,
      characterDetails: json['character details'] as String?,
      characterStory1: json['character story 1'] as String?,
      characterStory2: json['character story 2'] as String?,
      characterStory3: json['character story 3'] as String?,
      characterStory4: json['character story 4'] as String?,
      characterStory5: json['character story 5'] as String?,
      vision: json['vision'] as String?,
      picture: json['picture'] as String? ?? '',
      greetings: json['greetings'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'quality': quality,
      'element': element,
      'weapon': weapon,
      'region': region,
      'model': model,
      'personality': personality,
      'appearance': appearance,
      'official introduction': officialIntroduction,
      'character details': characterDetails,
      'character story 1': characterStory1,
      'character story 2': characterStory2,
      'character story 3': characterStory3,
      'character story 4': characterStory4,
      'character story 5': characterStory5,
      'vision': vision,
      'picture': picture,
      'greetings': greetings,
    };
  }

  /// Create a copy with updated fields
  Character copyWith({
    String? name,
    String? quality,
    String? element,
    String? weapon,
    String? region,
    String? model,
    String? personality,
    String? appearance,
    String? officialIntroduction,
    String? characterDetails,
    String? characterStory1,
    String? characterStory2,
    String? characterStory3,
    String? characterStory4,
    String? characterStory5,
    String? vision,
    String? picture,
    String? greetings,
  }) {
    return Character(
      name: name ?? this.name,
      quality: quality ?? this.quality,
      element: element ?? this.element,
      weapon: weapon ?? this.weapon,
      region: region ?? this.region,
      model: model ?? this.model,
      personality: personality ?? this.personality,
      appearance: appearance ?? this.appearance,
      officialIntroduction: officialIntroduction ?? this.officialIntroduction,
      characterDetails: characterDetails ?? this.characterDetails,
      characterStory1: characterStory1 ?? this.characterStory1,
      characterStory2: characterStory2 ?? this.characterStory2,
      characterStory3: characterStory3 ?? this.characterStory3,
      characterStory4: characterStory4 ?? this.characterStory4,
      characterStory5: characterStory5 ?? this.characterStory5,
      vision: vision ?? this.vision,
      picture: picture ?? this.picture,
      greetings: greetings ?? this.greetings,
    );
  }
}
