import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:teyvat_talk_app/data/api/api_service.dart';
import 'package:teyvat_talk_app/data/model/character.dart';
import 'package:teyvat_talk_app/static/api_state.dart';

/// Provider for character data from API
class CharacterProvider extends ChangeNotifier {
  final ApiService _apiService;

  CharacterProvider(this._apiService);

  ApiState _listState = ApiIdle();
  ApiState _detailState = ApiIdle();
  ApiState _searchState = ApiIdle();

  ApiState get listState => _listState;
  ApiState get detailState => _detailState;
  ApiState get searchState => _searchState;

  // Current filter values
  String? _currentElement;
  String? _currentWeapon;
  String? _currentRegion;
  String? _currentQuality;

  String? get currentElement => _currentElement;
  String? get currentWeapon => _currentWeapon;
  String? get currentRegion => _currentRegion;
  String? get currentQuality => _currentQuality;

  // Cached character list
  List<Character> _characters = [];
  List<Character> get characters => _characters;

  // Featured/random character
  Character? _featuredCharacter;
  Character? get featuredCharacter => _featuredCharacter;

  /// Fetch all characters with optional filters
  Future<void> fetchCharacters({
    String? element,
    String? weapon,
    String? region,
    String? quality,
  }) async {
    try {
      _listState = ApiLoading();
      notifyListeners();

      // Update current filters
      _currentElement = element;
      _currentWeapon = weapon;
      _currentRegion = region;
      _currentQuality = quality;

      final response = await _apiService.getCharacters(
        element: element,
        weapon: weapon,
        region: region,
        quality: quality,
      );

      if (response.success) {
        _characters = response.characters;
        if (_characters.isEmpty) {
          _listState = ApiEmpty();
        } else {
          _listState = CharacterListSuccess(_characters, count: response.count);
        }
      } else {
        _listState = ApiError(response.message);
      }
    } on Exception catch (e) {
      _listState = ApiError(e.toString().replaceAll('Exception: ', ''));
    } finally {
      notifyListeners();
      log(_listState.toString(), name: 'Character List State');
    }
  }

  /// Fetch character by name
  Future<void> fetchCharacterByName(String name) async {
    try {
      _detailState = ApiLoading();
      notifyListeners();

      final response = await _apiService.getCharacterByName(name);

      if (response.success && response.character != null) {
        _detailState = CharacterDetailSuccess(response.character!);
      } else {
        _detailState = ApiError(response.message);
      }
    } on Exception catch (e) {
      _detailState = ApiError(e.toString().replaceAll('Exception: ', ''));
    } finally {
      notifyListeners();
      log(_detailState.toString(), name: 'Character Detail State');
    }
  }

  /// Fetch featured/random character
  Future<void> fetchFeaturedCharacter() async {
    try {
      final response = await _apiService.getRandomCharacters(count: 1);

      if (response.success && response.characters.isNotEmpty) {
        _featuredCharacter = response.characters.first;
        notifyListeners();
      }
    } on Exception catch (e) {
      log(e.toString(), name: 'Featured Character Error');
    }
  }

  /// Search characters by keyword
  Future<void> searchCharacters(String keyword) async {
    if (keyword.isEmpty) {
      // Reset to all characters if keyword is empty
      _searchState = ApiIdle();
      notifyListeners();
      return;
    }

    try {
      _searchState = ApiLoading();
      notifyListeners();

      final response = await _apiService.searchCharacters(keyword);

      if (response.success) {
        if (response.characters.isEmpty) {
          _searchState = ApiEmpty();
        } else {
          _searchState = CharacterListSuccess(
            response.characters,
            count: response.count,
          );
        }
      } else {
        _searchState = ApiError(response.message);
      }
    } on Exception catch (e) {
      _searchState = ApiError(e.toString().replaceAll('Exception: ', ''));
    } finally {
      notifyListeners();
      log(_searchState.toString(), name: 'Search State');
    }
  }

  /// Clear search results
  void clearSearch() {
    _searchState = ApiIdle();
    notifyListeners();
  }

  /// Apply filter by region only (convenience method)
  Future<void> filterByRegion(String? region) async {
    await fetchCharacters(
      element: _currentElement,
      weapon: _currentWeapon,
      region: region == 'All' ? null : region,
      quality: _currentQuality,
    );
  }

  /// Apply filter by element only (convenience method)
  Future<void> filterByElement(String? element) async {
    await fetchCharacters(
      element: element == 'All' ? null : element,
      weapon: _currentWeapon,
      region: _currentRegion,
      quality: _currentQuality,
    );
  }

  /// Clear all filters
  Future<void> clearFilters() async {
    _currentElement = null;
    _currentWeapon = null;
    _currentRegion = null;
    _currentQuality = null;
    await fetchCharacters();
  }
}
