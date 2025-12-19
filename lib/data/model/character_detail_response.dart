import 'package:teyvat_talk_app/data/model/api_response.dart';
import 'package:teyvat_talk_app/data/model/character.dart';

/// Response for single character detail from API
class CharacterDetailResponse extends ApiResponse {
  final Character? character;

  const CharacterDetailResponse({
    required super.success,
    required super.message,
    this.character,
  });

  factory CharacterDetailResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>?;
    return CharacterDetailResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      character: data?['character'] != null
          ? Character.fromJson(data!['character'] as Map<String, dynamic>)
          : null,
    );
  }
}
