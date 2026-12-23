import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/products.dart';
import '../providers/store_provider.dart';
import '../utils/price_formatter.dart';
import '../widgets/product_artwork.dart';
import '../widgets/checkout_dialog.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  Future<void> _confirmClearCart(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('تفريغ السلة'),
        content: const Text('هل تريد حذف جميع المنتجات من السلة؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('تفريغ السلة'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await context.read<StoreProvider>().clearCart();
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<StoreProvider>();
    final colorScheme = Theme.of(context).colorScheme;

    final cartProducts = products.where((product) {
      return store.quantityOf(product.id) > 0;
    }).toList();

    final totalPrice = cartProducts.fold<double>(
      0,
      (total, product) => total + product.price * store.quantityOf(product.id),
    );

    final totalItems = cartProducts.fold<int>(
      0,
      (total, product) => total + store.quantityOf(product.id),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('سلة المشتريات'),
        centerTitle: true,
        actions: [
          if (cartProducts.isNotEmpty)
            IconButton(
              tooltip: 'تفريغ السلة',
              onPressed: () => _confirmClearCart(context),
              icon: const Icon(Icons.delete_outline),
            ),
          const SizedBox(width: 8),
        ],
      ),

      body: SafeArea(
        child: cartProducts.isEmpty
            ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.shopping_bag_outlined,
                      size: 72,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'سلة المشتريات فارغة',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'أضف المنتجات التي تعجبك',
                      style: TextStyle(color: colorScheme.onSurfaceVariant),
                    ),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('تصفح المنتجات'),
                    ),
                  ],
                ),
              )
            : Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'المنتجات المختارة',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          '$totalItems قطع',
                          style: TextStyle(color: colorScheme.primary),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      itemCount: cartProducts.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final product = cartProducts[index];
                        final quantity = store.quantityOf(product.id);

                        return Container(
                          key: ValueKey(product.id),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: SizedBox(
                                      width: 100,
                                      height: 100,
                                      child: ProductArtwork(product: product),
                                    ),
                                  ),
                                  const SizedBox(width: 14),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          product.name,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 15,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          'سعر القطعة: '
                                          '${formatPrice(product.price)}',
                                          style: TextStyle(
                                            color: colorScheme.onSurfaceVariant,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          formatPrice(product.price * quantity),
                                          style: TextStyle(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 17,
                                            color: colorScheme.primary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 12),

                              Row(
                                children: [
                                  IconButton.outlined(
                                    tooltip: 'تقليل الكمية',
                                    onPressed: () =>
                                        store.decreaseQuantity(product.id),
                                    icon: const Icon(Icons.remove),
                                  ),

                                  SizedBox(
                                    width: 40,
                                    child: Text(
                                      '$quantity',
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),

                                  IconButton.outlined(
                                    tooltip: 'زيادة الكمية',
                                    onPressed: () =>
                                        store.addToCart(product.id),
                                    icon: const Icon(Icons.add),
                                  ),

                                  const Spacer(),

                                  IconButton(
                                    tooltip: 'حذف المنتج',
                                    onPressed: () =>
                                        store.removeFromCart(product.id),
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: Colors.redAccent,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerLow,
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'الإجمالي',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              formatPrice(totalPrice),
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: colorScheme.primary,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: () {
                              showDialog<void>(
                                context: context,
                                builder: (_) => CheckoutDialog(
                                  products: cartProducts,
                                  quantities: store.cart,
                                  totalPrice: totalPrice,
                                ),
                              );
                            },
                            icon: const Icon(Icons.chat_outlined),
                            label: const Text('إتمام الطلب عبر WhatsApp'),
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
