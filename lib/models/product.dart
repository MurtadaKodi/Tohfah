import 'package:flutter/material.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.icon,
    required this.color,
    required this.rating,
    this.isNew = false,
    this.isBestSeller = false,
  });

  final String id;
  final String name;
  final String category;
  final double price;
  final String description;
  final String imageUrl;
  final IconData icon;
  final Color color;
  final double rating;

  final bool isNew;
  final bool isBestSeller;
}
