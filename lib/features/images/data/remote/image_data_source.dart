import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../../core/env.dart';
import '../response/image_response.dart';

class ImageDataSource {
  Future<List<ImageResponse>> searchImages(String query,int page) async {
    final url =
        'https://pixabay.com/api/?key=${Env.pixabayApiKey}&q=$query&image_type=photo&per_page=20&page=$page';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final jsonMap = json.decode(response.body);
      final hits = jsonMap['hits'] as List<dynamic>;
      return hits.map((hit) => ImageResponse.fromJson(hit)).toList();
    } else {
      throw Exception('Failed to load images');
    }
  }
}
