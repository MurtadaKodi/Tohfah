import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/whatsapp_helper.dart';
import '../utils/price_formatter.dart';

class CheckoutDialog extends StatefulWidget {
  const CheckoutDialog({
    required this.products,
    required this.quantities,
    required this.totalPrice,
    super.key,
  });

  final List<Product> products;
  final Map<String, int> quantities;
  final double totalPrice;

  @override
  State<CheckoutDialog> createState() => _CheckoutDialogState();
}

class _CheckoutDialogState extends State<CheckoutDialog> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _locationController = TextEditingController();
  final _notesController = TextEditingController();

  bool _isSending = false;

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _locationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String? _validateLocation(String? value) {
    final text = value?.trim() ?? '';

    if (text.isEmpty) return null;

    final uri = Uri.tryParse(text);

    if (uri == null || uri.scheme != 'https' || uri.host.isEmpty) {
      return 'يرجى إدخال رابط موقع صالح';
    }

    return null;
  }

  Future<void> _sendOrder() async {
    if (_isSending) return;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() => _isSending = true);

    try {
      final launched = await WhatsAppHelper.sendOrder(
        products: widget.products,
        quantities: widget.quantities,
        customerName: _nameController.text,
        customerAddress: _addressController.text,
        locationUrl: _locationController.text,
        notes: _notesController.text,
      );

      if (!mounted) return;

      if (launched) {
        Navigator.of(context).pop();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تعذر فتح WhatsApp، يرجى المحاولة مجدداً'),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e is StateError
                ? e.message.toString()
                : 'حدث خطأ أثناء فتح WhatsApp',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSending = false);
      }
    }
  }

  InputDecoration _decoration(String label, IconData icon, {String? hint}) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),

      title: const Text(
        'إتمام الطلب',
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.w800),
      ),

      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _nameController,
                  textInputAction: TextInputAction.next,
                  decoration: _decoration('اسم العميل *', Icons.person_outline),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'يرجى إدخال الاسم';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _addressController,
                  maxLines: 2,
                  decoration: _decoration(
                    'عنوان التوصيل *',
                    Icons.home_outlined,
                    hint: 'المنطقة وعنوان التوصيل',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'يرجى إدخال العنوان';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _locationController,
                  keyboardType: TextInputType.url,
                  textDirection: TextDirection.ltr,
                  decoration: _decoration(
                    'رابط الموقع (اختياري)',
                    Icons.location_on_outlined,
                    hint: 'https://maps.app.goo.gl/...',
                  ),
                  validator: _validateLocation,
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _notesController,
                  maxLines: 3,
                  decoration: _decoration('ملاحظات (اختياري)', Icons.edit_note),
                ),

                const SizedBox(height: 20),
                const Divider(),
                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'إجمالي الطلب',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    Text(
                      formatPrice(widget.totalPrice),
                      style: TextStyle(
                        color: colorScheme.primary,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                FilledButton.icon(
                  onPressed: _isSending ? null : _sendOrder,
                  icon: _isSending
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.chat_outlined),
                  label: Text(
                    _isSending
                        ? 'جاري فتح WhatsApp...'
                        : 'إرسال الطلب عبر WhatsApp',
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF128C7E),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),

                const SizedBox(height: 8),

                TextButton(
                  onPressed: _isSending
                      ? null
                      : () => Navigator.of(context).pop(),
                  child: const Text('إلغاء'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
