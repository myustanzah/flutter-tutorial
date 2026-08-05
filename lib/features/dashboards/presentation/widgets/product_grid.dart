import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';
import '../../data/models/cashier_model.dart';
import '../controllers/dashboard_controller.dart';

/// Responsive grid of product cards.
class ProductGrid extends StatelessWidget {
  final DashboardController controller;

  const ProductGrid({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (_, __) {
        final products = controller.filteredProducts;
        if (products.isEmpty) {
          return Center(
            child: Text('NO PRODUCTS FOUND',
                style: TextStyle(
                    color: AppColor.kTextSec,
                    fontSize: 12,
                    letterSpacing: 2,
                    fontFamily: 'monospace')),
          );
        }
        return GridView.builder(
          padding: EdgeInsets.zero,
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 1.0,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (_, i) => _ProductCard(
            product: products[i],
            quantity: controller.quantityOf(products[i].id),
            onTap: () => controller.addToCart(products[i]),
          ),
        );
      },
    );
  }
}

class _ProductCard extends StatelessWidget {
  final ProductModel product;
  final int quantity;
  final VoidCallback onTap;

  const _ProductCard({
    required this.product,
    required this.quantity,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final inCart = quantity > 0;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: AppColor.kBgMid,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: inCart
                ? AppColor.kCyan.withOpacity(0.5)
                : AppColor.kCyanDim.withOpacity(0.15),
            width: inCart ? 1.5 : 1,
          ),
          boxShadow: inCart
              ? [
                  BoxShadow(
                      color: AppColor.kCyan.withOpacity(0.12),
                      blurRadius: 14)
                ]
              : [],
        ),
        child: Stack(
          children: [
            // Glow overlay if in cart
            if (inCart)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: RadialGradient(
                      colors: [
                        AppColor.kCyan.withOpacity(0.07),
                        Colors.transparent
                      ],
                    ),
                  ),
                ),
              ),

            // Content
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(product.emoji, style: const TextStyle(fontSize: 28)),
                  const SizedBox(height: 6),
                  Text(
                    product.name,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: inCart ? AppColor.kCyan : AppColor.kTextPrim,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                      fontFamily: 'monospace',
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatPrice(product.price),
                    style: TextStyle(
                      color: AppColor.kGreen,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                      fontFamily: 'monospace',
                    ),
                  ),
                ],
              ),
            ),

            // Quantity badge
            if (quantity > 0)
              Positioned(
                top: 6,
                right: 6,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: const BoxDecoration(
                    color: AppColor.kCyan,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '$quantity',
                      style: const TextStyle(
                        color: AppColor.kBgDeep,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _formatPrice(double price) {
    final v = price.toInt();
    if (v >= 1000) {
      return 'Rp ${(v / 1000).toStringAsFixed(0)}K';
    }
    return 'Rp $v';
  }
}