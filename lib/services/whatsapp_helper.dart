import 'package:url_launcher/url_launcher.dart';

import '../config/store_config.dart';
import '../models/product.dart';
import '../utils/price_formatter.dart';

class WhatsAppHelper {
  WhatsAppHelper._();

  static Future<bool> sendOrder({
    required List<Product> products,
    required Map<String, int> quantities,
    required String customerName,
    required String customerAddress,
    String locationUrl = '',
    String notes = '',
  }) async {
    String phone = StoreConfig.whatsappPhone.replaceAll(RegExp(r'[^0-9]'), '');

    if (phone.length == 8) {
      phone = '974$phone';
    }

    if (!RegExp(r'^[1-9][0-9]{7,14}$').hasMatch(phone)) {
      throw StateError('رقم واتساب المتجر غير صالح');
    }

    if (products.isEmpty) {
      throw StateError('سلة المشتريات فارغة');
    }

    final message = StringBuffer();
    double total = 0;
    int totalItems = 0;

    message.writeln('مرحباً، لدي طلب جديد عبر *${StoreConfig.storeName}*');

    message.writeln('────────────────');
   message.writeln('*المنتجات المطلوبة:*');
    message.writeln();

    for (final product in products) {
      final quantity = quantities[product.id] ?? 0;

      if (quantity <= 0) continue;

      final itemTotal = product.price * quantity;

      total += itemTotal;
      totalItems += quantity;

      message.writeln('• ${product.name}');
      message.writeln('  الكمية: $quantity');
      message.writeln('  السعر: ${formatPrice(itemTotal)}');
      message.writeln();
    }

    if (totalItems == 0) {
      throw StateError('سلة المشتريات فارغة');
    }

    message.writeln('────────────────');
    message.writeln('عدد القطع: $totalItems');
    message.writeln('الإجمالي: ${formatPrice(total)}');

    message.writeln('────────────────');
    message.writeln('*بيانات العميل:*');
    message.writeln('الاسم: ${customerName.trim()}');
    message.writeln('العنوان: ${customerAddress.trim()}');

    if (locationUrl.trim().isNotEmpty) {
      message.writeln();
      message.writeln('*رابط الموقع:*');
      message.writeln(locationUrl.trim());
    }

    if (notes.trim().isNotEmpty) {
      message.writeln();
      message.writeln('*ملاحظات:*');
      message.writeln(notes.trim());
    }

    message.writeln('────────────────');
    message.writeln('تصفح، اختر، اطلب.');

    final encodedMessage = Uri.encodeComponent(message.toString());

    final whatsappUrl = Uri.parse('https://wa.me/$phone?text=$encodedMessage');

    return launchUrl(whatsappUrl, mode: LaunchMode.externalApplication);
  }
}
