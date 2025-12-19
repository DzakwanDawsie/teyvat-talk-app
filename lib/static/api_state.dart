import 'package:teyvat_talk_app/data/model/character.dart';

/// Sealed class for API state management
sealed class ApiState {}

/// Initial idle state
class ApiIdle extends ApiState {}

/// Loading state
class ApiLoading extends ApiState {}

/// Error state with message
class ApiError extends ApiState {
  final String message;
  ApiError(this.message);

  @override
  String toString() => 'ApiError: $message';
}

/// Success state for character list
class CharacterListSuccess extends ApiState {
  final List<Character> characters;
  final int count;
  CharacterListSuccess(this.characters, {this.count = 0});

  @override
  String toString() => 'CharacterListSuccess: ${characters.length} characters';
}

/// Success state for single character detail
class CharacterDetailSuccess extends ApiState {
  final Character character;
  CharacterDetailSuccess(this.character);

  @override
  String toString() => 'CharacterDetailSuccess: ${character.name}';
}

/// Success state for meta data (elements, weapons, regions)
class MetaSuccess extends ApiState {
  final List<String> items;
  MetaSuccess(this.items);

  @override
  String toString() => 'MetaSuccess: ${items.length} items';
}

/// Success state for chat message send
class ChatSendSuccess extends ApiState {
  final String aiMessage;
  ChatSendSuccess(this.aiMessage);

  @override
  String toString() =>
      'ChatSendSuccess: ${aiMessage.substring(0, aiMessage.length > 30 ? 30 : aiMessage.length)}...';
}

/// Empty state when no data found
class ApiEmpty extends ApiState {}
