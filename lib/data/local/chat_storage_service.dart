import 'dart:convert';
import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:teyvat_talk_app/data/model/chat_message.dart';

/// Service for storing and retrieving chat history from local storage
class ChatStorageService {
  static const String _keyPrefix = 'chat_history_';

  /// Get chat history for a specific character
  Future<List<ChatMessage>> getChatHistory(String characterName) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = _getKey(characterName);
      final jsonString = prefs.getString(key);

      if (jsonString == null || jsonString.isEmpty) {
        return [];
      }

      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList
          .map((json) => ChatMessage.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      log('Error loading chat history: $e', name: 'ChatStorageService');
      return [];
    }
  }

  /// Save chat history for a specific character
  Future<void> saveChatHistory(
    String characterName,
    List<ChatMessage> messages,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = _getKey(characterName);
      final jsonList = messages.map((m) => m.toJson()).toList();
      final jsonString = jsonEncode(jsonList);

      await prefs.setString(key, jsonString);
      log(
        'Saved ${messages.length} messages for $characterName',
        name: 'ChatStorageService',
      );
    } catch (e) {
      log('Error saving chat history: $e', name: 'ChatStorageService');
    }
  }

  /// Clear chat history for a specific character
  Future<void> clearChatHistory(String characterName) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = _getKey(characterName);
      await prefs.remove(key);
      log(
        'Cleared chat history for $characterName',
        name: 'ChatStorageService',
      );
    } catch (e) {
      log('Error clearing chat history: $e', name: 'ChatStorageService');
    }
  }

  /// Get all character names that have chat history
  Future<List<String>> getCharactersWithHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final keys = prefs.getKeys();
      return keys
          .where((key) => key.startsWith(_keyPrefix))
          .map((key) => key.replaceFirst(_keyPrefix, ''))
          .toList();
    } catch (e) {
      log(
        'Error getting characters with history: $e',
        name: 'ChatStorageService',
      );
      return [];
    }
  }

  String _getKey(String characterName) {
    // Normalize character name: lowercase and replace spaces with underscores
    final normalized = characterName.toLowerCase().replaceAll(' ', '_');
    return '$_keyPrefix$normalized';
  }
}
