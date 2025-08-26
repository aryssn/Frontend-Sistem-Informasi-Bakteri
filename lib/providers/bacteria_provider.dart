import 'package:flutter/foundation.dart';
import '../models/bacteria_model.dart';
import '../services/api_service.dart';

class BacteriaProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<Bacteria> _allBacteria = [];
  List<Bacteria> _filteredBacteria = [];
  Bacteria? _selectedBacteria;
  bool _isLoading = false;
  String _error = '';

  List<Bacteria> get allBacteria => _allBacteria;
  List<Bacteria> get filteredBacteria => _filteredBacteria;
  Bacteria? get selectedBacteria => _selectedBacteria;
  bool get isLoading => _isLoading;
  String get error => _error;

  // Load semua bakteri
  Future<void> loadAllBacteria() async {
    _setLoading(true);
    try {
      _allBacteria = await _apiService.getAllBacteria();
      _filteredBacteria = _allBacteria;
      _error = '';
    } catch (e) {
      _error = 'Failed to load bacteria: $e';
      if (kDebugMode) {
        print(_error);
      }
    } finally {
      _setLoading(false);
    }
  }

  // Load bakteri by ID
  Future<void> loadBacteriaById(int id) async {
    _setLoading(true);
    try {
      _selectedBacteria = await _apiService.getBacteriaById(id);
      _error = '';
    } catch (e) {
      _error = 'Failed to load bacteria details: $e';
      if (kDebugMode) {
        print(_error);
      }
    } finally {
      _setLoading(false);
    }
  }

  // Load bakteri baik
  Future<void> loadGoodBacteria() async {
    _setLoading(true);
    try {
      _filteredBacteria = await _apiService.getGoodBacteria();
      _error = '';
    } catch (e) {
      _error = 'Failed to load good bacteria: $e';
      if (kDebugMode) {
        print(_error);
      }
    } finally {
      _setLoading(false);
    }
  }

  // Load bakteri jahat
  Future<void> loadBadBacteria() async {
    _setLoading(true);
    try {
      _filteredBacteria = await _apiService.getBadBacteria();
      _error = '';
    } catch (e) {
      _error = 'Failed to load bad bacteria: $e';
      if (kDebugMode) {
        print(_error);
      }
    } finally {
      _setLoading(false);
    }
  }

  // Filter by shape
  Future<void> filterByShape(String shape) async {
    _setLoading(true);
    try {
      _filteredBacteria = await _apiService.getBacteriaByShape(shape);
      _error = '';
    } catch (e) {
      _error = 'Failed to filter by shape: $e';
      if (kDebugMode) {
        print(_error);
      }
    } finally {
      _setLoading(false);
    }
  }

  // Search bakteri
  Future<void> searchBacteria(String query) async {
    _setLoading(true);
    try {
      if (query.isEmpty) {
        _filteredBacteria = _allBacteria;
      } else {
        _filteredBacteria = await _apiService.searchBacteria(query);
      }
      _error = '';
    } catch (e) {
      _error = 'Failed to search bacteria: $e';
      if (kDebugMode) {
        print(_error);
      }
    } finally {
      _setLoading(false);
    }
  }

  // Reset filter
  void resetFilter() {
    _filteredBacteria = _allBacteria;
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}