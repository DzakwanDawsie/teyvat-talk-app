/// Represents a chat message
class ChatMessage {
  final String role;
  final String content;
  final DateTime? timestamp;

  const ChatMessage({
    required this.role,
    required this.content,
    this.timestamp,
  });

  /// Check if the message is from the user
  bool get isMe => role == 'user';

  /// Check if the message is from the assistant
  bool get isAssistant => role == 'assistant';

  /// Create a user message
  factory ChatMessage.user(String content) {
    return ChatMessage(
      role: 'user',
      content: content,
      timestamp: DateTime.now(),
    );
  }

  /// Create an assistant message
  factory ChatMessage.assistant(String content) {
    return ChatMessage(
      role: 'assistant',
      content: content,
      timestamp: DateTime.now(),
    );
  }

  /// Create from JSON (for local storage)
  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      role: json['role'] as String,
      content: json['content'] as String,
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'] as String)
          : null,
    );
  }

  /// Convert to JSON (for local storage)
  Map<String, dynamic> toJson() {
    return {
      'role': role,
      'content': content,
      'timestamp': timestamp?.toIso8601String(),
    };
  }

  /// Convert to API format (for sending to API)
  Map<String, dynamic> toApiFormat() {
    return {'role': role, 'content': content};
  }

  @override
  String toString() {
    return 'ChatMessage(role: $role, content: ${content.substring(0, content.length > 20 ? 20 : content.length)}...)';
  }
}
