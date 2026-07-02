import 'package:flutter/material.dart';
import 'package:local_convert/core/services/database_service.dart';
import 'package:local_convert/models/history_item.dart';

class HistoryProvider extends ChangeNotifier {
  List<HistoryItem>? _items = [];
  String _searchQuery = '';
  String _selectedFilter = 'All';

  List<HistoryItem>? get items  {
    return _items?.where((item) {
      final matchSearch = item.fileName.toLowerCase().contains(_searchQuery.toLowerCase()) || item.operation.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchFilter = _selectedFilter == 'All' || item.operation == _selectedFilter;
      return matchSearch && matchFilter;
    }).toList();
  }

  String get searchQuery => _searchQuery;
  String get selectedFilter => _selectedFilter;

  void loadHistory  () {
    _items = DatabaseService.getHistory();
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }

  Future<void> addHistory(Map<String, dynamic> data) async {
    final newItem = HistoryItem(
      id: DateTime.now().millisecond.toString(),
      fileName: data['fileName'],
      fileType: data['fileType'],
      filePath: data['filePath'],
      timestamp: data['timestamp'],
      operation: data['operation'],
      fileSize: data['fileSize'],
    );
    await DatabaseService.addToHistory(newItem);
    loadHistory();
  }

  Future<void> deleteHistory(String id) async {
    await DatabaseService.deleteHistoryItem(id);
    loadHistory();
  }

  Future<void> clearAllHistory() async {
    await DatabaseService.clearHistory();
    loadHistory();
  }
}