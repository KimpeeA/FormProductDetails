import 'package:flutter/material.dart';

class ProductData {
  final String name;
  final String serial;
  final double price;
  final String category;

  ProductData({
    required this.name,
    required this.serial,
    required this.price,
    required this.category,
  });

  Map<String, dynamic> toMap() => {
    'Product Name': name,
    'Serial Number': serial,
    'Price': price,
    'Category': category,
  };

  factory ProductData.fromControllers(
      TextEditingController nameCtrl,
      TextEditingController serialCtrl,
      TextEditingController priceCtrl,
      String category,
      ) {
    return ProductData(
      name: nameCtrl.text,
      serial: serialCtrl.text,
      price: double.tryParse(priceCtrl.text) ?? 0.0,
      category: category,
    );
  }
}
