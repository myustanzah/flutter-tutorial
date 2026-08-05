import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';
import '../../data/models/cashier_model.dart';
import '../controllers/dashboard_controller.dart';

/// Cart presented as a DraggableScrollableSheet.
/// Can be dragged between 40% and 95% of screen height.
class CartBottomSheet extends StatelessWidget {
  final DashboardController controller;
  const CartBottomSheet({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      expand: false,
      builder: (_, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: AppColor.kBgMid,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            boxShadow: [
              BoxShadow(
                color: Colors.black45,
                blurRadius: 30,
                offset: Offset(0, -5),
              ),
            ],
          ),
          child: ListenableBuilder(
            listenable: controller,
            builder: (_, __) => Column(
              children: [
                // Drag handle
                _DragHandle(),
                // Header
                _CartHeader(controller: controller),
                // Item list
                Expanded(
                  child: controller.cartItems.isEmpty
                      ? _EmptyCart()
                      : _CartItemList(
                          controller: controller,
                          scrollController: scrollController,
                        ),
                ),
                // Summary + checkout
                _CartSummary(
                  controller: controller,
                  bottomPadding: bottomPadding,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ─── Drag Handle ──────────────────────────────────────────────────────────────
class _DragHandle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 4),
      child: Container(
        width: 40, height: 4,
        decoration: BoxDecoration(
          color: AppColor.kCyanDim.withOpacity(0.4),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}

// ─── Cart Header ──────────────────────────────────────────────────────────────
class _CartHeader extends StatelessWidget {
  final DashboardController controller;
  const _CartHeader({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColor.kCyanDim.withOpacity(0.2)),
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.shopping_cart_outlined,
              color: AppColor.kCyan, size: 16),
          const SizedBox(width: 8),
          const Text('KERANJANG',
              style: TextStyle(
                  color: AppColor.kCyan,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                  fontFamily: 'monospace')),
          const Spacer(),
          if (controller.cartItems.isNotEmpty)
            GestureDetector(
              onTap: controller.clearCart,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.redAccent.withOpacity(0.4)),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text('HAPUS SEMUA',
                    style: TextStyle(
                        color: Colors.redAccent,
                        fontSize: 9,
                        letterSpacing: 1.2,
                        fontFamily: 'monospace')),
              ),
            ),
        ],
      ),
    );
  }
}

// ─── Empty Cart ───────────────────────────────────────────────────────────────
class _EmptyCart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart_outlined,
              color: AppColor.kTextSec.withOpacity(0.3), size: 48),
          const SizedBox(height: 12),
          Text('KERANJANG KOSONG',
              style: TextStyle(
                  color: AppColor.kTextSec.withOpacity(0.5),
                  fontSize: 11,
                  letterSpacing: 2,
                  fontFamily: 'monospace')),
        ],
      ),
    );
  }
}

// ─── Cart Item List ───────────────────────────────────────────────────────────
class _CartItemList extends StatelessWidget {
  final DashboardController controller;
  final ScrollController scrollController;

  const _CartItemList(
      {required this.controller, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      controller: scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: controller.cartItems.length,
      separatorBuilder: (_, __) =>
          Divider(color: AppColor.kCyanDim.withOpacity(0.1), height: 1),
      itemBuilder: (_, i) {
        final item = controller.cartItems[i];
        return _CartItemRow(item: item, controller: controller);
      },
    );
  }
}

class _CartItemRow extends StatelessWidget {
  final CartItemModel item;
  final DashboardController controller;
  const _CartItemRow({required this.item, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Text(item.product.emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: AppColor.kTextPrim,
                        fontSize: 12,
                        fontFamily: 'monospace')),
                Text('${_s(item.product.price)} × ${item.quantity}',
                    style: const TextStyle(
                        color: AppColor.kTextSec,
                        fontSize: 10,
                        fontFamily: 'monospace')),
              ],
            ),
          ),
          // Qty stepper
          Row(
            children: [
              _QtyBtn(
                icon: Icons.remove,
                onTap: () => controller.removeFromCart(item.product.id),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text('${item.quantity}',
                    style: const TextStyle(
                        color: AppColor.kCyan,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'monospace')),
              ),
              _QtyBtn(
                icon: Icons.add,
                onTap: () => controller.addToCart(item.product),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Text(_s(item.subtotal),
              style: const TextStyle(
                  color: AppColor.kGreen,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'monospace')),
        ],
      ),
    );
  }

  String _s(double val) {
    final v = val.toInt();
    return v >= 1000 ? 'Rp ${(v / 1000).toStringAsFixed(0)}K' : 'Rp $v';
  }
}

class _QtyBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _QtyBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 26, height: 26,
        decoration: BoxDecoration(
          border: Border.all(color: AppColor.kCyanDim.withOpacity(0.4)),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, color: AppColor.kCyan, size: 13),
      ),
    );
  }
}

// ─── Cart Summary + Checkout ──────────────────────────────────────────────────
class _CartSummary extends StatelessWidget {
  final DashboardController controller;
  final double bottomPadding;

  const _CartSummary(
      {required this.controller, required this.bottomPadding});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 14, 16, 14 + bottomPadding),
      decoration: BoxDecoration(
        color: AppColor.kBgDeep,
        border: Border(
          top: BorderSide(color: AppColor.kCyanDim.withOpacity(0.2)),
        ),
      ),
      child: Column(
        children: [
          _Row('SUBTOTAL', _fmt(controller.subtotal)),
          const SizedBox(height: 5),
          _Row('PPN 10%', _fmt(controller.tax)),
          const SizedBox(height: 10),
          Container(height: 1, color: AppColor.kCyanDim.withOpacity(0.25)),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('TOTAL',
                  style: TextStyle(
                      color: AppColor.kCyan,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                      fontFamily: 'monospace')),
              Text(_fmt(controller.total),
                  style: const TextStyle(
                      color: AppColor.kCyan,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'monospace')),
            ],
          ),
          const SizedBox(height: 12),
          _PaymentMethods(controller: controller),
          const SizedBox(height: 10),
          _CheckoutButton(controller: controller),
        ],
      ),
    );
  }

  String _fmt(double val) {
    final parts = val.toStringAsFixed(0).split('');
    final sb = StringBuffer();
    for (int i = 0; i < parts.length; i++) {
      if (i != 0 && (parts.length - i) % 3 == 0) sb.write('.');
      sb.write(parts[i]);
    }
    return 'Rp $sb';
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;
  const _Row(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: const TextStyle(
                color: AppColor.kTextSec,
                fontSize: 10,
                letterSpacing: 1.5,
                fontFamily: 'monospace')),
        Text(value,
            style: const TextStyle(
                color: AppColor.kTextPrim,
                fontSize: 11,
                fontFamily: 'monospace')),
      ],
    );
  }
}

class _PaymentMethods extends StatelessWidget {
  final DashboardController controller;
  const _PaymentMethods({required this.controller});

  @override
  Widget build(BuildContext context) {
    const methods = ['Cash', 'QRIS', 'Debit'];
    return Row(
      children: methods.map((m) {
        final sel = controller.paymentMethod == m;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: GestureDetector(
              onTap: () => controller.selectPaymentMethod(m),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(vertical: 9),
                decoration: BoxDecoration(
                  color: sel ? AppColor.kPurple.withOpacity(0.25) : null,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: sel
                        ? AppColor.kPurple
                        : AppColor.kCyanDim.withOpacity(0.2),
                  ),
                ),
                child: Center(
                  child: Text(m,
                      style: TextStyle(
                          color: sel ? AppColor.kCyan : AppColor.kTextSec,
                          fontSize: 10,
                          fontWeight: sel ? FontWeight.bold : FontWeight.normal,
                          letterSpacing: 0.5,
                          fontFamily: 'monospace')),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _CheckoutButton extends StatelessWidget {
  final DashboardController controller;
  const _CheckoutButton({required this.controller});

  @override
  Widget build(BuildContext context) {
    final empty = controller.cartItems.isEmpty;

    return GestureDetector(
      onTap: empty ? null : controller.checkout,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        height: 52,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: empty
              ? null
              : const LinearGradient(
                  colors: [AppColor.kPurple, AppColor.kCyan]),
          color: empty ? AppColor.kBgMid : null,
          border: empty
              ? Border.all(color: AppColor.kCyanDim.withOpacity(0.15))
              : null,
          boxShadow: empty
              ? []
              : [
                  BoxShadow(
                    color: AppColor.kCyan.withOpacity(0.22),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  )
                ],
        ),
        child: Center(
          child: controller.isProcessing
              ? const SizedBox(
                  width: 20, height: 20,
                  child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor:
                          AlwaysStoppedAnimation<Color>(Colors.white)))
              : controller.showSuccess
                  ? const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check_circle_outline,
                            color: AppColor.kGreen, size: 18),
                        SizedBox(width: 8),
                        Text('BERHASIL!',
                            style: TextStyle(
                                color: AppColor.kGreen,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2,
                                fontFamily: 'monospace')),
                      ],
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.point_of_sale_rounded,
                            color: empty ? AppColor.kTextSec : Colors.white,
                            size: 18),
                        const SizedBox(width: 8),
                        Text('PROSES PEMBAYARAN',
                            style: TextStyle(
                                color: empty
                                    ? AppColor.kTextSec
                                    : Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.5,
                                fontFamily: 'monospace')),
                      ],
                    ),
        ),
      ),
    );
  }
}