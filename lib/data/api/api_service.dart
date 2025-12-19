import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

import 'package:teyvat_talk_app/data/model/character_list_response.dart';
import 'package:teyvat_talk_app/data/model/character_detail_response.dart';
import 'package:teyvat_talk_app/data/model/chat_message.dart';
import 'package:teyvat_talk_app/data/model/chat_response.dart';
import 'package:teyvat_talk_app/data/model/meta_response.dart';

/// API Service for Genshin Character API
class ApiService {
  static String get baseUrl => dotenv.env['BASE_URL'] ?? '';

  /// Get all characters with optional filters
  Future<CharacterListResponse> getCharacters({
    String? element,
    String? weapon,
    String? region,
    String? quality,
  }) async {
    try {
      final queryParams = <String, String>{};
      if (element != null && element.isNotEmpty) {
        queryParams['element'] = element;
      }
      if (weapon != null && weapon.isNotEmpty) {
        queryParams['weapon'] = weapon;
      }
      if (region != null && region.isNotEmpty) {
        queryParams['region'] = region;
      }
      if (quality != null && quality.isNotEmpty) {
        queryParams['quality'] = quality;
      }

      final uri = Uri.parse(
        '$baseUrl/characters',
      ).replace(queryParameters: queryParams.isEmpty ? null : queryParams);

      log(uri.toString(), name: 'API Request');

      final response = await http.get(uri);

      log(response.body, name: 'API Response');

      if (response.statusCode == 200) {
        return CharacterListResponse.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load characters: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('No Internet Connection. Please check your network.');
    } catch (e) {
      log(e.toString(), name: 'API Error');
      throw Exception('Failed to load characters: $e');
    }
  }

  /// Get character by name
  Future<CharacterDetailResponse> getCharacterByName(String name) async {
    try {
      final uri = Uri.parse('$baseUrl/characters/$name');

      log(uri.toString(), name: 'API Request');

      final response = await http.get(uri);

      log(response.body, name: 'API Response');

      if (response.statusCode == 200) {
        return CharacterDetailResponse.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 404) {
        throw Exception('Character not found');
      } else {
        throw Exception('Failed to load character: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('No Internet Connection. Please check your network.');
    } catch (e) {
      log(e.toString(), name: 'API Error');
      throw Exception('Failed to load character: $e');
    }
  }

  /// Get random character(s)
  Future<CharacterListResponse> getRandomCharacters({int count = 1}) async {
    try {
      final uri = Uri.parse('$baseUrl/characters/random').replace(
        queryParameters: count > 1 ? {'count': count.toString()} : null,
      );

      log(uri.toString(), name: 'API Request');

      final response = await http.get(uri);

      log(response.body, name: 'API Response');

      if (response.statusCode == 200) {
        return CharacterListResponse.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load random characters');
      }
    } on SocketException {
      throw Exception('No Internet Connection. Please check your network.');
    } catch (e) {
      log(e.toString(), name: 'API Error');
      throw Exception('Failed to load random characters: $e');
    }
  }

  /// Search characters by keyword
  Future<CharacterListResponse> searchCharacters(String keyword) async {
    try {
      final uri = Uri.parse(
        '$baseUrl/characters/search',
      ).replace(queryParameters: {'keyword': keyword});

      log(uri.toString(), name: 'API Request');

      final response = await http.get(uri);

      log(response.body, name: 'API Response');

      if (response.statusCode == 200) {
        return CharacterListResponse.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to search characters');
      }
    } on SocketException {
      throw Exception('No Internet Connection. Please check your network.');
    } catch (e) {
      log(e.toString(), name: 'API Error');
      throw Exception('Failed to search characters: $e');
    }
  }

  /// Get all available elements
  Future<MetaResponse> getElements() async {
    try {
      final uri = Uri.parse('$baseUrl/meta/elements');

      log(uri.toString(), name: 'API Request');

      final response = await http.get(uri);

      log(response.body, name: 'API Response');

      if (response.statusCode == 200) {
        return MetaResponse.fromElementsJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load elements');
      }
    } on SocketException {
      throw Exception('No Internet Connection. Please check your network.');
    } catch (e) {
      log(e.toString(), name: 'API Error');
      throw Exception('Failed to load elements: $e');
    }
  }

  /// Get all available weapons
  Future<MetaResponse> getWeapons() async {
    try {
      final uri = Uri.parse('$baseUrl/meta/weapons');

      log(uri.toString(), name: 'API Request');

      final response = await http.get(uri);

      log(response.body, name: 'API Response');

      if (response.statusCode == 200) {
        return MetaResponse.fromWeaponsJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load weapons');
      }
    } on SocketException {
      throw Exception('No Internet Connection. Please check your network.');
    } catch (e) {
      log(e.toString(), name: 'API Error');
      throw Exception('Failed to load weapons: $e');
    }
  }

  /// Get all available regions
  Future<MetaResponse> getRegions() async {
    try {
      final uri = Uri.parse('$baseUrl/meta/regions');

      log(uri.toString(), name: 'API Request');

      final response = await http.get(uri);

      log(response.body, name: 'API Response');

      if (response.statusCode == 200) {
        return MetaResponse.fromRegionsJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load regions');
      }
    } on SocketException {
      throw Exception('No Internet Connection. Please check your network.');
    } catch (e) {
      log(e.toString(), name: 'API Error');
      throw Exception('Failed to load regions: $e');
    }
  }

  /// Send a chat message to a character (AI)
  Future<ChatResponse> sendChatMessage({
    required String character,
    required List<ChatMessage> messages,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl/chat');

      final body = jsonEncode({
        'character': character,
        'messages': messages.map((m) => m.toApiFormat()).toList(),
      });

      log(uri.toString(), name: 'API Request');
      log(body, name: 'API Request Body');

      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: body,
      );

      log(response.body, name: 'API Response');

      if (response.statusCode == 200) {
        return ChatResponse.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to send message: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('No Internet Connection. Please check your network.');
    } catch (e) {
      log(e.toString(), name: 'API Error');
      throw Exception('Failed to send message: $e');
    }
  }
}
