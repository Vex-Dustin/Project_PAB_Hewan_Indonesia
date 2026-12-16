import 'package:flutter/foundation.dart';

/// Versi awal: favorit hanya disimpan di memori (hilang saat aplikasi ditutup).
class FavoriteProvider extends ChangeNotifier {
  final List<String> _favoriteIds = [];

  List<String> get favoriteIds => _favoriteIds;
  int get count => _favoriteIds.length;
  bool isFavorite(String id) => _favoriteIds.contains(id);

  void toggleFavorite(String id) {
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    notifyListeners();
  }
}
