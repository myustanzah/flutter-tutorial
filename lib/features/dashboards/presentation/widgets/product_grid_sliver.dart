import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';
import '../../data/models/cashier_model.dart';
import '../controllers/dashboard_controller.dart';

/// Product grid rendered as a proper SliverGrid.
/// This eliminates ALL overflow issues — height is determined by content.
class ProductGridSliver extends StatelessWidget {
  final DashboardController controller;
  const ProductGridSliver({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (_, __) {
        final products = controller.filteredProducts;

        if (products.isEmpty) {
          return const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Center(
                child: Text('PRODUK TIDAK DITEMUKAN',
                    style: TextStyle(
                        color: AppColor.kTextSec,
                        fontSize: 11,
                        letterSpacing: 2,
                        fontFamily: 'monospace')),
              ),
            ),
          );
        }

        return SliverGrid(
          delegate: SliverChildBuilderDelegate(
            (_, i) => _ProductCard(
              product: products[i],
              quantity: controller.quantityOf(products[i].id),
              onTap: () => controller.addToCart(products[i]),
            ),
            childCount: products.length,
          ),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.88,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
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
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: AppColor.kBgMid,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: inCart
                ? AppColor.kCyan.withOpacity(0.55)
                : AppColor.kCyanDim.withOpacity(0.15),
            width: inCart ? 1.5 : 1,
          ),
          boxShadow: inCart
              ? [BoxShadow(color: AppColor.kCyan.withOpacity(0.12), blurRadius: 12)]
              : [],
        ),
        child: Stack(
          children: [
            if (inCart)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: RadialGradient(colors: [
                      AppColor.kCyan.withOpacity(0.07),
                      Colors.transparent,
                    ]),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(product.emoji,
                      style: const TextStyle(fontSize: 26)),
                  const SizedBox(height: 5),
                  Text(
                    product.name,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: inCart ? AppColor.kCyan : AppColor.kTextPrim,
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                      height: 1.3,
                      fontFamily: 'monospace',
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    _price(product.price),
                    style: const TextStyle(
                      color: AppColor.kGreen,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'monospace',
                    ),
                  ),
                ],
              ),
            ),
            if (quantity > 0)
              Positioned(
                top: 5, right: 5,
                child: Container(
                  width: 18, height: 18,
                  decoration: const BoxDecoration(
                    color: AppColor.kCyan,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text('$quantity',
                        style: const TextStyle(
                            color: AppColor.kBgDeep,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'monospace')),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _price(double price) {
    final v = price.toInt();
    return v >= 1000 ? 'Rp ${(v / 1000).toStringAsFixed(0)}K' : 'Rp $v';
  }
}