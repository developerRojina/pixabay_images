import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/model/entities/ image_entity.dart';

class ImageLocalSource {
  static const _favoritesKey = 'favorites';

  final SharedPreferences prefs;

  ImageLocalSource(this.prefs);

  Future<void> saveFavorites(List<ImageEntity> favorites) async {
    final jsonList = favorites.map((e) => _toJson(e)).toList();
    final jsonString = jsonEncode(jsonList);
    await prefs.setString(_favoritesKey, jsonString);
  }

  List<ImageEntity> loadFavorites() {
    final jsonString = prefs.getString(_favoritesKey);
    if (jsonString == null || jsonString.isEmpty) return [];
    final List<dynamic> jsonList = jsonDecode(jsonString);
    return jsonList.map((e) => _fromJson(e)).toList();
  }

  Map<String, dynamic> _toJson(ImageEntity image) => {
    'id': image.id,
    'user': image.user,
    'imageUrl': image.imageUrl,
    'imageSize': image.imageSize,
  };

  ImageEntity _fromJson(Map<String, dynamic> json) => ImageEntity(
    id: json['id'] as int,
    user: json['user'] as String,
    imageUrl: json['imageUrl'] as String,
    imageSize: json['imageSize'] as int,
  );
}
