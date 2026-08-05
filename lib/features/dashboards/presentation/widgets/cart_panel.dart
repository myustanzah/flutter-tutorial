import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';
import '../../data/models/cashier_model.dart';
import '../controllers/dashboard_controller.dart';

/// Right-side cart panel showing items, totals, payment method selector.
class CartPanel extends StatelessWidget {
  final DashboardController controller;

  const CartPanel({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (_, __) => Container(
        decoration: BoxDecoration(
          color: AppColor.kBgMid,
          border: Border(
            left: BorderSide(color: AppColor.kCyanDim.withOpacity(0.2)),
          ),
        ),
        child: Column(
          children: [
            _buildHeader(),
            Expanded(child: _buildCartList()),
            _buildSummary(),
          ],
        ),
      ),
    );
  }

  // ── Header ─────────────────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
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
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                  fontFamily: 'monospace')),
          const Spacer(),
          if (controller.cartItems.isNotEmpty)
            GestureDetector(
              onTap: controller.clearCart,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(
                      color: Colors.redAccent.withOpacity(0.4)),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text('CLEAR',
                    style: TextStyle(
                        color: Colors.redAccent,
                        fontSize: 9,
                        letterSpacing: 1.5,
                        fontFamily: 'monospace')),
              ),
            ),
        ],
      ),
    );
  }

  // ── Cart list ──────────────────────────────────────────────────────────────
  Widget _buildCartList() {
    if (controller.cartItems.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_cart_outlined,
                color: AppColor.kTextSec.withOpacity(0.3), size: 40),
            const SizedBox(height: 12),
            Text('KERANJANG KOSONG',
                style: TextStyle(
                    color: AppColor.kTextSec.withOpacity(0.5),
                    fontSize: 10,
                    letterSpacing: 2,
                    fontFamily: 'monospace')),
          ],
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: controller.cartItems.length,
      separatorBuilder: (_, __) =>
          Divider(color: AppColor.kCyanDim.withOpacity(0.1), height: 1),
      itemBuilder: (_, i) =>
          _CartItemRow(item: controller.cartItems[i], controller: controller),
    );
  }

  // ── Summary ────────────────────────────────────────────────────────────────
  Widget _buildSummary() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.kBgDeep,
        border: Border(
          top: BorderSide(color: AppColor.kCyanDim.withOpacity(0.2)),
        ),
      ),
      child: Column(
        children: [
          _SummaryRow(
              label: 'SUBTOTAL', value: _fmt(controller.subtotal)),
          const SizedBox(height: 6),
          _SummaryRow(
              label: 'PPN 10%', value: _fmt(controller.tax)),
          const SizedBox(height: 10),
          Container(height: 1, color: AppColor.kCyanDim.withOpacity(0.3)),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('TOTAL',
                  style: TextStyle(
                      color: AppColor.kCyan,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                      fontFamily: 'monospace')),
              Text(_fmt(controller.total),
                  style: const TextStyle(
                      color: AppColor.kCyan,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                      fontFamily: 'monospace')),
            ],
          ),
          const SizedBox(height: 14),
          _buildPaymentMethods(),
          const SizedBox(height: 12),
          _buildCheckoutButton(),
        ],
      ),
    );
  }

  Widget _buildPaymentMethods() {
    const methods = ['Cash', 'QRIS', 'Debit'];
    return Row(
      children: methods.map((m) {
        final isSelected = controller.paymentMethod == m;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: GestureDetector(
              onTap: () => controller.selectPaymentMethod(m),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(vertical: 7),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColor.kPurple.withOpacity(0.3)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isSelected
                        ? AppColor.kPurple
                        : AppColor.kCyanDim.withOpacity(0.2),
                  ),
                ),
                child: Center(
                  child: Text(m,
                      style: TextStyle(
                          color: isSelected
                              ? AppColor.kCyan
                              : AppColor.kTextSec,
                          fontSize: 9,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                          letterSpacing: 1,
                          fontFamily: 'monospace')),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCheckoutButton() {
    return GestureDetector(
      onTap: controller.cartItems.isEmpty ? null : controller.checkout,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: controller.cartItems.isEmpty
              ? LinearGradient(colors: [
                  AppColor.kBgMid,
                  AppColor.kBgMid,
                ])
              : const LinearGradient(
                  colors: [AppColor.kPurple, AppColor.kCyan]),
          border: Border.all(
            color: controller.cartItems.isEmpty
                ? AppColor.kCyanDim.withOpacity(0.15)
                : Colors.transparent,
          ),
          boxShadow: controller.cartItems.isNotEmpty
              ? [
                  BoxShadow(
                      color: AppColor.kCyan.withOpacity(0.2),
                      blurRadius: 14,
                      offset: const Offset(0, 4))
                ]
              : [],
        ),
        child: Center(
          child: controller.isProcessing
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor:
                          AlwaysStoppedAnimation<Color>(Colors.white)))
              : controller.showSuccess
                  ? const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check_circle_outline_rounded,
                            color: AppColor.kGreen, size: 16),
                        SizedBox(width: 6),
                        Text('PEMBAYARAN BERHASIL!',
                            style: TextStyle(
                                color: AppColor.kGreen,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.5,
                                fontFamily: 'monospace')),
                      ],
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.point_of_sale_rounded,
                          color: controller.cartItems.isEmpty
                              ? AppColor.kTextSec
                              : Colors.white,
                          size: 16,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'PROSES PEMBAYARAN',
                          style: TextStyle(
                              color: controller.cartItems.isEmpty
                                  ? AppColor.kTextSec
                                  : Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2,
                              fontFamily: 'monospace'),
                        ),
                      ],
                    ),
        ),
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

// ─── Cart Item Row ─────────────────────────────────────────────────────────────
class _CartItemRow extends StatelessWidget {
  final CartItemModel item;
  final DashboardController controller;

  const _CartItemRow({required this.item, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(item.product.emoji, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: AppColor.kTextPrim,
                        fontSize: 11,
                        fontFamily: 'monospace')),
                Text(
                  'Rp ${_fmtShort(item.product.price)} × ${item.quantity}',
                  style: const TextStyle(
                      color: AppColor.kTextSec,
                      fontSize: 9,
                      fontFamily: 'monospace'),
                ),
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
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text('${item.quantity}',
                    style: const TextStyle(
                        color: AppColor.kCyan,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'monospace')),
              ),
              _QtyBtn(
                icon: Icons.add,
                onTap: () => controller.addToCart(item.product),
              ),
            ],
          ),
          const SizedBox(width: 8),
          Text(
            'Rp ${_fmtShort(item.subtotal)}',
            style: const TextStyle(
                color: AppColor.kGreen,
                fontSize: 10,
                fontWeight: FontWeight.bold,
                fontFamily: 'monospace'),
          ),
        ],
      ),
    );
  }

  String _fmtShort(double val) {
    final v = val.toInt();
    return v >= 1000 ? '${(v / 1000).toStringAsFixed(0)}K' : '$v';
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
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          border: Border.all(color: AppColor.kCyanDim.withOpacity(0.4)),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Icon(icon, color: AppColor.kCyan, size: 12),
      ),
    );
  }
}

// ─── Summary Row ───────────────────────────────────────────────────────────────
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