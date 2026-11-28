import 'package:flutter/foundation.dart';

import '../data/dummy_menu.dart';
import '../models/menu_item.dart';

class MenuProvider extends ChangeNotifier {
  String _query = '';
  String _category = 'Semua';
  bool _onlyFavorites = false;
  final Set<int> _favorites = {};

  String get category => _category;
  bool get onlyFavorites => _onlyFavorites;
  int get favoriteCount => _favorites.length;
  bool isFavorite(int id) => _favorites.contains(id);

  List<MenuItem> get items {
    final q = _query.toLowerCase();
    return dummyMenu.where((m) {
      final okCategory = _category == 'Semua' || m.category == _category;
      final okQuery = q.isEmpty ||
          m.name.toLowerCase().contains(q) ||
          m.description.toLowerCase().contains(q);
      final okFav = !_onlyFavorites || _favorites.contains(m.id);
      return okCategory && okQuery && okFav;
    }).toList();
  }

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void setCategory(String value) {
    _category = value;
    notifyListeners();
  }

  void toggleFavorite(int id) {
    _favorites.contains(id) ? _favorites.remove(id) : _favorites.add(id);
    notifyListeners();
  }

  void toggleOnlyFavorites() {
    _onlyFavorites = !_onlyFavorites;
    notifyListeners();
  }
}