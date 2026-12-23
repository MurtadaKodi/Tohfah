import 'package:flutter/material.dart';

import '../models/product.dart';

class ProductArtwork extends StatelessWidget {
  const ProductArtwork({required this.product, super.key});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Image.network(
      product.imageUrl,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(
        color: colorScheme.brightness == Brightness.dark
            ? const Color(0xFF35332F)
            : product.color,
        alignment: Alignment.center,
        child: Icon(product.icon, size: 72, color: colorScheme.primary),
      ),
    );
  }
}
