import 'package:teyvat_talk_app/data/model/api_response.dart';
import 'package:teyvat_talk_app/data/model/character.dart';

/// Response for list of characters from API
class CharacterListResponse extends ApiResponse {
  final int count;
  final List<Character> characters;

  const CharacterListResponse({
    required super.success,
    required super.message,
    required this.count,
    required this.characters,
  });

  factory CharacterListResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>?;
    return CharacterListResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      count: data?['count'] as int? ?? 0,
      characters: data?['characters'] != null
          ? List<Character>.from(
              (data!['characters'] as List).map((x) => Character.fromJson(x)),
            )
          : <Character>[],
    );
  }
}
