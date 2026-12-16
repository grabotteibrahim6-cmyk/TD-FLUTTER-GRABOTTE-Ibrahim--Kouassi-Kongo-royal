import 'dart:convert';
import 'dart:io' show HttpClient, HttpException;
import '../models/products.dart';

class ProductApi {
  ProductApi(HttpClient? client) : _client = client ?? HttpClient();

  final HttpClient _client;
  static final _base = Uri.parse('https://fakestoreapi.com/products');
  static const _delai = Duration(seconds: 10);

  Future<List<Products>> fetchAll() async {
    final request = await _client.getUrl(_base).timeout(_delai);
    final rep = await request.close().timeout(_delai);
    if (rep.statusCode != 200) {
      throw HttpException('Erreur ${rep.statusCode}');
    }

    final body = await rep.transform(utf8.decoder).join();
    final List<dynamic> data = json.decode(body);
    return data
        .map((j) => Products.fromJson(j as Map<String, dynamic>))
        .toList();
  }
}

