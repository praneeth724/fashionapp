import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../providers/cart_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/gold_button.dart';
import 'order_success_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _postalController = TextEditingController();
  final _cardNumberController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvcController = TextEditingController();

  int _selectedPayment = 0; // 0 = card, 1 = paypal
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _postalController.dispose();
    _cardNumberController.dispose();
    _expiryController.dispose();
    _cvcController.dispose();
    super.dispose();
  }

  void _placeOrder() {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (mounted) {
          setState(() => _isLoading = false);
          final cart = context.read<CartProvider>();
          final address =
              '${_nameController.text}, ${_addressController.text}, ${_cityController.text} ${_postalController.text}';
          final order = cart.placeOrder(address);
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => OrderSuccessScreen(order: order),
            ),
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final items = cart.items.values.toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: AppColors.onSurfaceVariant, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Digital Atelier',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: AppColors.primary,
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Checkout',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.8,
                  color: AppColors.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Review your selection and provide delivery details.',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 32),

              // Shipping Address
              _SectionHeader(
                  icon: Icons.local_shipping_outlined, title: 'Shipping Address'),
              const SizedBox(height: 16),
              _FieldLabel('Full Name'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                style: GoogleFonts.inter(fontSize: 14, color: AppColors.onSurface),
                decoration: const InputDecoration(hintText: 'Julianne Moore'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Please enter your name' : null,
              ),
              const SizedBox(height: 16),
              _FieldLabel('Address Line'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _addressController,
                style: GoogleFonts.inter(fontSize: 14, color: AppColors.onSurface),
                decoration:
                    const InputDecoration(hintText: '123 Atelier Avenue'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Please enter your address' : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _FieldLabel('City'),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _cityController,
                          style: GoogleFonts.inter(
                              fontSize: 14, color: AppColors.onSurface),
                          decoration:
                              const InputDecoration(hintText: 'Paris'),
                          validator: (v) => v == null || v.isEmpty
                              ? 'Required'
                              : null,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _FieldLabel('Postal Code'),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _postalController,
                          keyboardType: TextInputType.number,
                          style: GoogleFonts.inter(
                              fontSize: 14, color: AppColors.onSurface),
                          decoration:
                              const InputDecoration(hintText: '75001'),
                          validator: (v) => v == null || v.isEmpty
                              ? 'Required'
                              : null,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Payment Method
              _SectionHeader(
                  icon: Icons.payments_outlined, title: 'Payment Method'),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () =>
                          setState(() => _selectedPayment = 0),
                      child: _PaymentOption(
                        icon: Icons.credit_card_rounded,
                        title: 'Credit Card',
                        subtitle: 'Visa, Mastercard, Amex',
                        isSelected: _selectedPayment == 0,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () =>
                          setState(() => _selectedPayment = 1),
                      child: _PaymentOption(
                        icon: Icons.account_balance_wallet_outlined,
                        title: 'PayPal',
                        subtitle: 'Fast and secure checkout',
                        isSelected: _selectedPayment == 1,
                      ),
                    ),
                  ),
                ],
              ),

              // Card details
              if (_selectedPayment == 0) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _FieldLabel('Card Number'),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _cardNumberController,
                        keyboardType: TextInputType.number,
                        style: GoogleFonts.inter(
                            fontSize: 14, color: AppColors.onSurface),
                        decoration: InputDecoration(
                          hintText: '**** **** **** 1234',
                          fillColor: AppColors.surfaceContainerLowest,
                          suffixIcon: const Icon(Icons.lock_outline_rounded,
                              size: 18,
                              color: AppColors.onSurfaceVariant),
                        ),
                        validator: (v) => _selectedPayment == 0 &&
                                (v == null || v.isEmpty)
                            ? 'Required'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _FieldLabel('Expiry'),
                                const SizedBox(height: 8),
                                TextFormField(
                                  controller: _expiryController,
                                  style: GoogleFonts.inter(
                                      fontSize: 14,
                                      color: AppColors.onSurface),
                                  decoration: const InputDecoration(
                                      hintText: 'MM / YY',
                                      fillColor:
                                          AppColors.surfaceContainerLowest),
                                  validator: (v) =>
                                      _selectedPayment == 0 &&
                                              (v == null || v.isEmpty)
                                          ? 'Required'
                                          : null,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _FieldLabel('CVC'),
                                const SizedBox(height: 8),
                                TextFormField(
                                  controller: _cvcController,
                                  keyboardType: TextInputType.number,
                                  obscureText: true,
                                  style: GoogleFonts.inter(
                                      fontSize: 14,
                                      color: AppColors.onSurface),
                                  decoration: const InputDecoration(
                                      hintText: '***',
                                      fillColor:
                                          AppColors.surfaceContainerLowest),
                                  validator: (v) =>
                                      _selectedPayment == 0 &&
                                              (v == null || v.isEmpty)
                                          ? 'Required'
                                          : null,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 32),

              // Order Summary
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order Summary',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...items.take(3).map(
                          (item) => Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: CachedNetworkImage(
                                    imageUrl: item.product.imageUrl,
                                    width: 64,
                                    height: 80,
                                    fit: BoxFit.cover,
                                    placeholder: (_, __) => Container(
                                        color: AppColors.surfaceContainerHighest),
                                    errorWidget: (_, __, ___) => Container(
                                        color: AppColors.surfaceContainerHighest),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.product.name,
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.onSurface,
                                        ),
                                      ),
                                      Text(
                                        'Size: ${item.selectedSize} • Qty: ${item.quantity}',
                                        style: GoogleFonts.inter(
                                          fontSize: 12,
                                          color: AppColors.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Text(
                                  '\$${item.totalPrice.toStringAsFixed(0)}',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    Container(
                      height: 1,
                      color: AppColors.outlineVariant.withOpacity(0.2),
                    ),
                    const SizedBox(height: 16),
                    _SummaryLine('Subtotal',
                        '\$${cart.subtotal.toStringAsFixed(0)}'),
                    const SizedBox(height: 8),
                    _SummaryLine('Shipping',
                        cart.shipping == 0 ? 'Free' : '\$${cart.shipping}'),
                    const SizedBox(height: 8),
                    _SummaryLine(
                        'Tax', '\$${cart.tax.toStringAsFixed(2)}'),
                    const SizedBox(height: 12),
                    Container(
                      height: 1,
                      color: AppColors.outlineVariant.withOpacity(0.2),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.onSurface,
                          ),
                        ),
                        Text(
                          '\$${cart.total.toStringAsFixed(2)}',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(
            20, 16, 20, MediaQuery.of(context).padding.bottom + 16),
        decoration: BoxDecoration(
          color: AppColors.background,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GoldButton(
              label: 'Place Order',
              onPressed: _placeOrder,
              isLoading: _isLoading,
              icon: const Icon(Icons.arrow_forward_rounded,
                  color: Colors.white, size: 18),
            ),
            const SizedBox(height: 10),
            Text(
              'By placing your order, you agree to our Terms of Service and Privacy Policy.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 11,
                color: AppColors.onSurfaceVariant.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;

  const _SectionHeader({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        const SizedBox(width: 8),
        Text(
          title.toUpperCase(),
          style: GoogleFonts.inter(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
            color: AppColors.onSurface,
          ),
        ),
      ],
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: GoogleFonts.inter(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.8,
        color: AppColors.onSurfaceVariant,
      ),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isSelected;

  const _PaymentOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.surfaceContainerLowest
            : AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected
              ? AppColors.primary.withOpacity(0.3)
              : Colors.transparent,
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon,
              size: 28,
              color: isSelected
                  ? AppColors.primary
                  : AppColors.onSurfaceVariant),
          const SizedBox(height: 8),
          Text(title,
              style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.onSurface)),
          Text(subtitle,
              style: GoogleFonts.inter(
                  fontSize: 11, color: AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }
}

class _SummaryLine extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryLine(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: GoogleFonts.inter(
                fontSize: 13, color: AppColors.onSurfaceVariant)),
        Text(value,
            style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.onSurface)),
      ],
    );
  }
}
