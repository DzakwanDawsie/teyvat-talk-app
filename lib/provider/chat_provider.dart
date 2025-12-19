import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:teyvat_talk_app/data/api/api_service.dart';
import 'package:teyvat_talk_app/data/local/chat_storage_service.dart';
import 'package:teyvat_talk_app/data/model/chat_message.dart';
import 'package:teyvat_talk_app/static/api_state.dart';

/// Provider for managing chat state and interactions
class ChatProvider extends ChangeNotifier {
  final ApiService _apiService;
  final ChatStorageService _storageService;

  ChatProvider(this._apiService, this._storageService);

  ApiState _sendState = ApiIdle();
  ApiState get sendState => _sendState;

  List<ChatMessage> _messages = [];
  List<ChatMessage> get messages => _messages;

  String? _currentCharacter;
  String? get currentCharacter => _currentCharacter;

  bool _isTyping = false;
  bool get isTyping => _isTyping;

  /// Initialize chat with a character and load history
  Future<void> initChat(String characterName) async {
    if (_currentCharacter == characterName && _messages.isNotEmpty) {
      // Already initialized for this character
      return;
    }

    _currentCharacter = characterName;
    _messages = [];
    _sendState = ApiIdle();
    _isTyping = false;
    notifyListeners();

    // Load chat history from local storage
    await loadChatHistory(characterName);
  }

  /// Load chat history from local storage
  Future<void> loadChatHistory(String characterName) async {
    try {
      final history = await _storageService.getChatHistory(characterName);
      _messages = history;
      notifyListeners();
      log(
        'Loaded ${_messages.length} messages for $characterName',
        name: 'ChatProvider',
      );
    } catch (e) {
      log('Error loading chat history: $e', name: 'ChatProvider');
    }
  }

  /// Send a message to the character
  Future<void> sendMessage(String content) async {
    if (content.trim().isEmpty || _currentCharacter == null) return;

    try {
      // Add user message
      final userMessage = ChatMessage.user(content);
      _messages.add(userMessage);
      _isTyping = true;
      _sendState = ApiLoading();
      notifyListeners();

      // Save to local storage immediately
      await _saveHistory();

      // Send to API
      final response = await _apiService.sendChatMessage(
        character: _currentCharacter!,
        messages: _messages,
      );

      if (response.success && response.aiMessage != null) {
        // Add AI response
        final aiMessage = ChatMessage.assistant(response.aiMessage!);
        _messages.add(aiMessage);
        _sendState = ChatSendSuccess(response.aiMessage!);

        // Save updated history
        await _saveHistory();
      } else {
        _sendState = ApiError(response.message);
      }
    } on Exception catch (e) {
      _sendState = ApiError(e.toString().replaceAll('Exception: ', ''));
    } finally {
      _isTyping = false;
      notifyListeners();
      log(_sendState.toString(), name: 'Chat Send State');
    }
  }

  /// Save current chat history to local storage
  Future<void> _saveHistory() async {
    if (_currentCharacter != null) {
      await _storageService.saveChatHistory(_currentCharacter!, _messages);
    }
  }

  /// Clear chat history for current character
  Future<void> clearChat() async {
    if (_currentCharacter != null) {
      await _storageService.clearChatHistory(_currentCharacter!);
      _messages = [];
      _sendState = ApiIdle();
      notifyListeners();
    }
  }

  /// Reset state when switching characters
  void resetState() {
    _currentCharacter = null;
    _messages = [];
    _sendState = ApiIdle();
    _isTyping = false;
  }
}
