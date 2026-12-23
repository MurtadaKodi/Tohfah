import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tohfah/pages/cart_page.dart';
import 'package:tohfah/pages/favorites_page.dart';
import 'package:tohfah/providers/store_provider.dart';

import '../data/products.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import 'product_details_page.dart';

class ProductCatalogPage extends StatefulWidget {
  const ProductCatalogPage({required this.onToggleTheme, super.key});

  final VoidCallback onToggleTheme;

  @override
  State<ProductCatalogPage> createState() => _ProductCatalogPageState();
}

class _ProductCatalogPageState extends State<ProductCatalogPage> {
  final _searchController = TextEditingController();
  String _selectedCategory = 'الكل';
  String _searchQuery = '';

  List<String> get _categories => const [
    'الكل',
    'وصل حديثاً',
    'الأكثر مبيعاً',
    'عناية وجمال',
    'عطور وبخور',
    'تحف',
    'أزياء',
    'إلكترونيات',
    'إكسسوارات',
  ];

  List<Product> get _visibleProducts => products.where((product) {
    final bool matchesCategory;

    switch (_selectedCategory) {
      case 'الكل':
        matchesCategory = true;
        break;

      case 'وصل حديثاً':
        matchesCategory = product.isNew;
        break;

      case 'الأكثر مبيعاً':
        matchesCategory = product.isBestSeller;
        break;

      default:
        matchesCategory = product.category == _selectedCategory;
    }

    final matchesSearch = product.name.contains(_searchQuery.trim());

    return matchesCategory && matchesSearch;
  }).toList();

  Map<String, List<Product>> get _productSections {
    final sections = <String, List<Product>>{};

    for (final product in _visibleProducts) {
      final sectionName = _selectedCategory == 'الكل'
          ? product.category
          : _selectedCategory;

      sections.putIfAbsent(sectionName, () => []).add(product);
    }

    return sections;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final totalCartItems = context.select<StoreProvider, int>(
      (store) => store.totalCartItems,
    );
    final visibleProducts = _visibleProducts;
    final productSections = _productSections;
    final colorScheme = Theme.of(context).colorScheme;
    final isDarkMode = colorScheme.brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Row(
          children: [
            Icon(Icons.auto_awesome, color: colorScheme.primary, size: 23),
            const SizedBox(width: 8),
            Text(
              'تُحفة',
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: isDarkMode ? 'الوضع الفاتح' : 'الوضع الداكن',
            onPressed: widget.onToggleTheme,
            icon: Icon(
              isDarkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
          ),
          IconButton(
            tooltip: 'المفضلة',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      FavoritesPage(onToggleTheme: widget.onToggleTheme),
                ),
              );
            },
            icon: const Icon(Icons.favorite_border),
          ),
          IconButton(
            tooltip: 'سلة المشتريات',
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute<void>(builder: (_) => const CartPage()));
            },
            icon: Badge(
              isLabelVisible: totalCartItems > 0,
              label: Text('$totalCartItems'),
              backgroundColor: colorScheme.primary,
              textColor: colorScheme.onPrimary,
              child: const Icon(Icons.shopping_bag_outlined),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        top: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'اختيارات تليق بك',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: colorScheme.onSurface,
                          ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'اكتشف قطعاً مميزة لكل يوم',
                      style: TextStyle(color: colorScheme.onSurfaceVariant),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: _searchController,
                      onChanged: (value) => setState(() {
                        _searchQuery = value;
                      }),
                      decoration: InputDecoration(
                        hintText: 'ابحث عن منتج...',
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: colorScheme.surfaceContainerHighest,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      height: 40,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _categories.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final category = _categories[index];
                          final selected = category == _selectedCategory;
                          return ChoiceChip(
                            label: Text(category),
                            selected: selected,
                            showCheckmark: false,
                            onSelected: (_) => setState(() {
                              _selectedCategory = category;
                            }),
                            backgroundColor: colorScheme.surfaceContainerLow,
                            selectedColor: colorScheme.primary,
                            labelStyle: TextStyle(
                              color: selected
                                  ? colorScheme.onPrimary
                                  : colorScheme.onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                            side: BorderSide.none,
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 22),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'منتجات مختارة',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        Text(
                          '${visibleProducts.length} منتجات',
                          style: TextStyle(color: colorScheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            if (visibleProducts.isEmpty)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: Center(child: Text('لا توجد منتجات مطابقة للبحث')),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final section = productSections.entries.elementAt(index);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Text(
                              section.key,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                          ),
                          SizedBox(
                            height: 270,
                            child: ListView.separated(
                              key: ValueKey('category-row-${section.key}'),
                              scrollDirection: Axis.horizontal,
                              itemCount: section.value.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(width: 14),
                              itemBuilder: (context, productIndex) {
                                final product = section.value[productIndex];
                                return SizedBox(
                                  width: 185,
                                  child: ProductCard(
                                    product: product,
                                    onTap: () => Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) => ProductDetailsPage(
                                          product: product,
                                          onToggleTheme: widget.onToggleTheme,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    );
                  }, childCount: productSections.length),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
