import 'package:flutter/foundation.dart';

class MyFavoritesProvider with ChangeNotifier {
  List<int> _myFavorites = [];

  List<int> get myFavorites => _myFavorites;

  void addFavorites(int itemIndex) {
    myFavorites.add(itemIndex);
    notifyListeners();
  }

  void removeFavorites(int itemIndex) {
    myFavorites.remove(itemIndex);
    notifyListeners();
  }
}
