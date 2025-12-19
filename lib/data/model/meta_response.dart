import 'package:teyvat_talk_app/data/model/api_response.dart';

/// Response for meta data endpoints (elements, weapons, regions)
class MetaResponse extends ApiResponse {
  final List<String> items;

  const MetaResponse({
    required super.success,
    required super.message,
    required this.items,
  });

  /// Factory constructor for elements response
  factory MetaResponse.fromElementsJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>?;
    return MetaResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      items: data?['elements'] != null
          ? List<String>.from(data!['elements'] as List)
          : <String>[],
    );
  }

  /// Factory constructor for weapons response
  factory MetaResponse.fromWeaponsJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>?;
    return MetaResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      items: data?['weapons'] != null
          ? List<String>.from(data!['weapons'] as List)
          : <String>[],
    );
  }

  /// Factory constructor for regions response
  factory MetaResponse.fromRegionsJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>?;
    return MetaResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      items: data?['regions'] != null
          ? List<String>.from(data!['regions'] as List)
          : <String>[],
    );
  }
}
