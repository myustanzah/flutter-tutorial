import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/constants/app_color.dart';
import '../controllers/dashboard_controller.dart';
import '../widgets/cart_bottom_sheet.dart';
import '../widgets/category_filter_tab.dart';
import '../widgets/dashboard_top_bar.dart';
import '../widgets/product_grid_sliver.dart';
import '../widgets/product_search_bar.dart';
import '../widgets/recent_transaction.dart';
import '../widgets/stats_summary_row.dart';

/// Mobile-first Cashier Dashboard.
/// - Edge-to-edge display (hides Android nav bar)
/// - CustomScrollView for the entire catalog — no overflow possible
/// - Cart opens as DraggableScrollableSheet (bottom sheet)
/// - FAB shows cart count + total
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  final _controller = DashboardController();

  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();

    // Hide Android nav bar, go edge-to-edge
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
    _fadeAnim =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _handleLogout() {
    Navigator.of(context).pushReplacementNamed('/login');
  }

  void _openCart() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      useSafeArea: false,
      builder: (_) => CartBottomSheet(controller: _controller),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: AppColor.kBgDeep,
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: FadeTransition(
        opacity: _fadeAnim,
        child: Column(
          children: [
            DashboardTopBar(onLogout: _handleLogout),
            Expanded(
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  // Stats
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
                      child: StatsSummaryRow(controller: _controller),
                    ),
                  ),
                  // Search
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
                      child: ProductSearchBar(controller: _controller),
                    ),
                  ),
                  // Categories
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(14, 10, 14, 0),
                      child: CategoryFilterTabs(controller: _controller),
                    ),
                  ),
                  // Section header
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(14, 14, 14, 8),
                      child: Row(
                        children: [
                          Container(
                            width: 3, height: 14,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                              gradient: const LinearGradient(
                                colors: [AppColor.kCyan, AppColor.kPurple],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text('DAFTAR PRODUK',
                              style: TextStyle(
                                color: AppColor.kTextPrim,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2.5,
                                fontFamily: 'monospace',
                              )),
                        ],
                      ),
                    ),
                  ),
                  // Product grid as a proper Sliver
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    sliver: ProductGridSliver(controller: _controller),
                  ),
                  // Recent transactions
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(14, 16, 14, 0),
                      child: RecentTransactionsPanel(controller: _controller),
                    ),
                  ),
                  // Space for FAB + bottom inset
                  SliverToBoxAdapter(
                    child: SizedBox(height: 90 + bottomPadding),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _CartFab(
        controller: _controller,
        onTap: _openCart,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

// ─── Floating Cart Button ─────────────────────────────────────────────────────
class _CartFab extends StatelessWidget {
  final DashboardController controller;
  final VoidCallback onTap;

  const _CartFab({required this.controller, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: ListenableBuilder(
        listenable: controller,
        builder: (_, __) => GestureDetector(
          onTap: onTap,
          child: Container(
            height: 54,
            padding: const EdgeInsets.symmetric(horizontal: 22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: const LinearGradient(
                  colors: [AppColor.kPurple, AppColor.kCyan]),
              boxShadow: [
                BoxShadow(
                  color: AppColor.kCyan.withOpacity(0.35),
                  blurRadius: 20,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.shopping_cart_rounded,
                    color: Colors.white, size: 20),
                const SizedBox(width: 8),
                if (controller.cartCount > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text('${controller.cartCount}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'monospace',
                        )),
                  )
                else
                  const Text('KERANJANG',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                        fontFamily: 'monospace',
                      )),
                if (controller.cartCount > 0) ...[
                  const SizedBox(width: 10),
                  Text(_fmt(controller.total),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                        fontFamily: 'monospace',
                      )),
                ],
              ],
            ),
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