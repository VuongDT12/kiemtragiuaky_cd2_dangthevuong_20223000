import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class NewsProvider with ChangeNotifier {
  List<News> _newsList = [];
  String _searchQuery = '';
  bool _isLoading = false;
  String _errorMessage = '';
  int _currentTabIndex = 0;

  // Getters
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  int get currentTabIndex => _currentTabIndex;

  List<News> get newsList {
    if (_searchQuery.isEmpty) return _newsList;
    return _newsList
        .where((item) => item.title.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  List<News> get favoriteNews {
    return _newsList.where((item) => item.isFavorite).toList();
  }

  // Actions
  void setTabIndex(int index) {
    _currentTabIndex = index;
    notifyListeners();
  }

  Future<void> fetchNews() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      // Thêm Header User-Agent để tránh bị chặn 403 trên một số thiết bị/mạng
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'User-Agent': 'PostmanRuntime/7.28.4', // Giả lập trình duyệt để tránh 403
        },
      ).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        _newsList = data.map((item) => News.fromJson(item)).toList();
      } else {
        _errorMessage = 'Lỗi máy chủ (${response.statusCode}). Thử lại sau.';
      }
    } catch (e) {
      _errorMessage = 'Không có kết nối mạng hoặc server bận.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void searchNews(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void toggleFavorite(int id) {
    final index = _newsList.indexWhere((item) => item.id == id);
    if (index != -1) {
      _newsList[index].isFavorite = !_newsList[index].isFavorite;
      notifyListeners();
    }
  }
}
