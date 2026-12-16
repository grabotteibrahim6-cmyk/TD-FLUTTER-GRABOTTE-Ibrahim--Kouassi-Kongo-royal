import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';

class Products {
  final int id;
  final String title;
  final double price;
  final String category;
  final String image;
  final double rate;

  const Products({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.image,
    required this.rate,
  });
  factory Products.fromJson(Map<String, dynamic> j){
    final rating = j['String'] as Map<String, dynamic> ?;
    return Products
      (
      id: j['id']  as int,
      title: j['title'] as String ,
      price: (j['price'] as num).toDouble(),
      category: j['category'] as String,
      image: j['image'] as String,
      rate: ( rating?['rate'] as num?)?.toDouble() ?? 0,
    );
  }

}