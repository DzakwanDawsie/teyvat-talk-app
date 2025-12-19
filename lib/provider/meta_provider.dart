import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:teyvat_talk_app/data/api/api_service.dart';
import 'package:teyvat_talk_app/static/api_state.dart';

/// Provider for meta data (elements, weapons, regions) from API
class MetaProvider extends ChangeNotifier {
  final ApiService _apiService;

  MetaProvider(this._apiService);

  ApiState _elementsState = ApiIdle();
  ApiState _weaponsState = ApiIdle();
  ApiState _regionsState = ApiIdle();

  ApiState get elementsState => _elementsState;
  ApiState get weaponsState => _weaponsState;
  ApiState get regionsState => _regionsState;

  // Cached meta data
  List<String> _elements = [];
  List<String> _weapons = [];
  List<String> _regions = [];

  List<String> get elements => _elements;
  List<String> get weapons => _weapons;
  List<String> get regions => _regions;

  // With "All" option prepended for UI
  List<String> get elementsWithAll => ['All', ..._elements];
  List<String> get weaponsWithAll => ['All', ..._weapons];
  List<String> get regionsWithAll => ['All', ..._regions];

  /// Fetch all elements
  Future<void> fetchElements() async {
    try {
      _elementsState = ApiLoading();
      notifyListeners();

      final response = await _apiService.getElements();

      if (response.success) {
        _elements = response.items;
        _elementsState = MetaSuccess(_elements);
      } else {
        _elementsState = ApiError(response.message);
      }
    } on Exception catch (e) {
      _elementsState = ApiError(e.toString().replaceAll('Exception: ', ''));
    } finally {
      notifyListeners();
      log(_elementsState.toString(), name: 'Elements State');
    }
  }

  /// Fetch all weapons
  Future<void> fetchWeapons() async {
    try {
      _weaponsState = ApiLoading();
      notifyListeners();

      final response = await _apiService.getWeapons();

      if (response.success) {
        _weapons = response.items;
        _weaponsState = MetaSuccess(_weapons);
      } else {
        _weaponsState = ApiError(response.message);
      }
    } on Exception catch (e) {
      _weaponsState = ApiError(e.toString().replaceAll('Exception: ', ''));
    } finally {
      notifyListeners();
      log(_weaponsState.toString(), name: 'Weapons State');
    }
  }

  /// Fetch all regions
  Future<void> fetchRegions() async {
    try {
      _regionsState = ApiLoading();
      notifyListeners();

      final response = await _apiService.getRegions();

      if (response.success) {
        _regions = response.items;
        _regionsState = MetaSuccess(_regions);
      } else {
        _regionsState = ApiError(response.message);
      }
    } on Exception catch (e) {
      _regionsState = ApiError(e.toString().replaceAll('Exception: ', ''));
    } finally {
      notifyListeners();
      log(_regionsState.toString(), name: 'Regions State');
    }
  }

  /// Fetch all meta data at once
  Future<void> fetchAllMeta() async {
    await Future.wait([fetchElements(), fetchWeapons(), fetchRegions()]);
  }
}
