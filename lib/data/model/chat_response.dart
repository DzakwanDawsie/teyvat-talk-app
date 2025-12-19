/// Response model for Chat API
class ChatResponse {
  final bool success;
  final String message;
  final String? character;
  final String? aiMessage;

  const ChatResponse({
    required this.success,
    required this.message,
    this.character,
    this.aiMessage,
  });

  factory ChatResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>?;
    return ChatResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      character: data?['character'] as String?,
      aiMessage: data?['message'] as String?,
    );
  }

  @override
  String toString() {
    return 'ChatResponse(success: $success, character: $character, aiMessage: $aiMessage)';
  }
}
