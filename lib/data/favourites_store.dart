import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/person.dart';

class FavouritesStore {
  static const _keyFavourites = 'saved_favourites';

  Future<List<Person>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final rawList = prefs.getStringList(_keyFavourites) ?? const [];
    return rawList
        .map((item) => Person.fromStoredJson(
              jsonDecode(item) as Map<String, dynamic>,
            ))
        .toList();
  }

  Future<void> save(List<Person> people) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = people.map((p) => jsonEncode(p.toStoredJson())).toList();
    await prefs.setStringList(_keyFavourites, encoded);
  }
}