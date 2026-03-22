import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../models/cart_item.dart';
import '../../providers/cart_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/gold_button.dart';
import '../checkout/checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, _) {
        final items = cart.items.values.toList();

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.background,
            elevation: 0,
            leading: Navigator.of(context).canPop()
                ? IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new_rounded,
                        color: AppColors.onSurfaceVariant, size: 20),
                    onPressed: () => Navigator.of(context).pop(),
                  )
                : null,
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
          body: items.isEmpty
              ? _EmptyCart(context)
              : Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header
                            Text(
                              'Cart',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 48,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -1.5,
                                height: 1.0,
                                color: AppColors.onSurface,
                              ),
                            ),
                            Text(
                              '${cart.itemCount} ${cart.itemCount == 1 ? 'ITEM' : 'ITEMS'} SELECTED',
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 2,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Cart items
                            ...items.map((item) => Column(
                                  children: [
                                    _CartItemWidget(item: item, cart: cart),
                                    const SizedBox(height: 20),
                                    Container(
                                      height: 1,
                                      color: AppColors.outlineVariant
                                          .withOpacity(0.15),
                                    ),
                                    const SizedBox(height: 20),
                                  ],
                                )),

                            // Order Summary
                            Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceContainerLowest,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.04),
                                    blurRadius: 20,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Order Summary',
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.onSurface,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  _SummaryRow(
                                      label: 'Subtotal',
                                      value:
                                          '\$${cart.subtotal.toStringAsFixed(0)}'),
                                  const SizedBox(height: 12),
                                  _SummaryRow(
                                    label: 'Estimated Shipping',
                                    value: cart.shipping == 0
                                        ? 'Free'
                                        : '\$${cart.shipping.toStringAsFixed(0)}',
                                  ),
                                  const SizedBox(height: 12),
                                  _SummaryRow(
                                      label: 'Tax (8%)',
                                      value:
                                          '\$${cart.tax.toStringAsFixed(0)}'),
                                  Container(
                                    margin: const EdgeInsets.symmetric(
                                        vertical: 16),
                                    height: 1,
                                    color: AppColors.outlineVariant
                                        .withOpacity(0.15),
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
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
                                        '\$${cart.total.toStringAsFixed(0)}',
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 22,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 20),

                                  // Trust badges
                                  _TrustBadge(
                                    icon: Icons.verified_user_outlined,
                                    text: 'Secure checkout with SSL encryption',
                                  ),
                                  const SizedBox(height: 10),
                                  _TrustBadge(
                                    icon: Icons.local_shipping_outlined,
                                    text:
                                        'Free express shipping on orders over \$500',
                                  ),
                                  const SizedBox(height: 20),

                                  // Promo code
                                  Text(
                                    'PROMO CODE',
                                    style: GoogleFonts.inter(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.8,
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: TextField(
                                          style: GoogleFonts.inter(
                                              fontSize: 13),
                                          decoration: InputDecoration(
                                            hintText: 'Enter code',
                                            fillColor:
                                                AppColors.surfaceContainerHigh,
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                    horizontal: 18,
                                                    vertical: 14),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(999),
                                              borderSide: BorderSide.none,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        height: 48,
                                        decoration: BoxDecoration(
                                          color:
                                              AppColors.surfaceContainerHighest,
                                          borderRadius:
                                              BorderRadius.circular(999),
                                        ),
                                        child: TextButton(
                                          onPressed: () {},
                                          style: TextButton.styleFrom(
                                            foregroundColor:
                                                AppColors.onSurface,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 20),
                                          ),
                                          child: Text(
                                            'Apply',
                                            style: GoogleFonts.inter(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              letterSpacing: 1.2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),

                    // Checkout button
                    Container(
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
                      child: GoldButton(
                        label: 'Proceed to Checkout',
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (_) => const CheckoutScreen()),
                        ),
                        icon: const Icon(Icons.arrow_forward_rounded,
                            color: Colors.white, size: 18),
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }

  Widget _EmptyCart(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_bag_outlined,
              size: 80, color: AppColors.outlineVariant),
          const SizedBox(height: 20),
          Text(
            'Your cart is empty',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Explore our curated collection',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 32),
          GoldButton(
            label: 'Start Shopping',
            width: 200,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}

class _CartItemWidget extends StatelessWidget {
  final CartItem item;
  final CartProvider cart;

  const _CartItemWidget({required this.item, required this.cart});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: CachedNetworkImage(
            imageUrl: item.product.imageUrl,
            width: 100,
            height: 120,
            fit: BoxFit.cover,
            placeholder: (_, __) => Container(
                color: AppColors.surfaceContainerLow,
                width: 100,
                height: 120),
            errorWidget: (_, __, ___) => Container(
                color: AppColors.surfaceContainerLow,
                width: 100,
                height: 120),
          ),
        ),
        const SizedBox(width: 16),

        // Info
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.product.category.toUpperCase(),
                style: GoogleFonts.inter(
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item.product.name,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.onSurface,
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 4),
              Text(
                'Size: ${item.selectedSize}',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Quantity control
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: () => cart.updateQuantity(
                              item.id, item.quantity - 1),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            child: const Icon(Icons.remove_rounded,
                                size: 16, color: AppColors.onSurface),
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            '${item.quantity}',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.onSurface,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => cart.updateQuantity(
                              item.id, item.quantity + 1),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            child: const Icon(Icons.add_rounded,
                                size: 16, color: AppColors.onSurface),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Price
                  Text(
                    '\$${item.totalPrice.toStringAsFixed(0)}',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () => cart.removeItem(item.id),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.delete_outline_rounded,
                        size: 16, color: AppColors.error),
                    const SizedBox(width: 4),
                    Text(
                      'Remove',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                        color: AppColors.error,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: GoogleFonts.inter(
                fontSize: 14, color: AppColors.onSurfaceVariant)),
        Text(value,
            style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.onSurface)),
      ],
    );
  }
}

class _TrustBadge extends StatelessWidget {
  final IconData icon;
  final String text;

  const _TrustBadge({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.inter(
                fontSize: 12, color: AppColors.onSurfaceVariant),
          ),
        ),
      ],
    );
  }
}
