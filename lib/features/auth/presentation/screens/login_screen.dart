import 'package:flutter/material.dart';
// import '../../../../features/dashboards/presentation/screens/dashboard_screen.dart';
import '../controllers/login_controller.dart';
import '../widgets/animated_grid_bg.dart';
import '../widgets/biometric_option.dart';
import '../widgets/corner_decor.dart';
import '../widgets/glow_orbs.dart';
import '../widgets/login_brand_header.dart';
import '../widgets/login_button.dart';
import '../widgets/login_form_card.dart';
import '../widgets/login_headline.dart';
import '../widgets/scan_line_effect.dart';

/// Login screen — thin orchestrator.
/// All visual pieces live in /widgets, all state lives in LoginController.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  // ── Animation controllers ──────────────────────────────────────────────────
  late final AnimationController _bgController;
  late final AnimationController _scanController;
  late final AnimationController _pulseController;
  late final AnimationController _fadeController;

  late final Animation<double> _fadeAnim;
  late final Animation<double> _slideAnim;

  // ── Business logic ─────────────────────────────────────────────────────────
  final _controller = LoginController();

  @override
  void initState() {
    super.initState();


    // Navigate to dashboard after successful login
    // _controller.onLoginSuccess = () {
    //   if (!mounted) return;
    //   Navigator.of(context).pushReplacement(
    //     PageRouteBuilder(
    //       pageBuilder: (_, __, ___) => const DashboardScreen(),
    //       transitionsBuilder: (_, anim, __, child) =>
    //           FadeTransition(opacity: anim, child: child),
    //       transitionDuration: const Duration(milliseconds: 500),
    //     ),
    //   );
    // };

    _controller.onLoginSuccess = () {
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed('/dashboard');
    };

    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    _scanController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnim = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );

    _slideAnim = Tween<double>(begin: 40, end: 0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeOutCubic),
    );

    Future.delayed(
      const Duration(milliseconds: 200),
      _fadeController.forward,
    );
  }

  @override
  void dispose() {
    _bgController.dispose();
    _scanController.dispose();
    _pulseController.dispose();
    _fadeController.dispose();
    _controller.dispose();
    super.dispose();
  }

  // ── Build ──────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background layers
          AnimatedGridBackground(animation: _bgController),
          GlowOrbs(pulseAnimation: _pulseController),
          ScanLineEffect(animation: _scanController),

          // Corner accents
          const CornerDecor(position: CornerPosition.topRight),
          const CornerDecor(position: CornerPosition.bottomLeft),

          // Main content
          SafeArea(
            child: AnimatedBuilder(
              animation: _fadeAnim,
              builder: (_, child) => Opacity(
                opacity: _fadeAnim.value,
                child: Transform.translate(
                  offset: Offset(0, _slideAnim.value),
                  child: child,
                ),
              ),
              child: _buildScrollContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScrollContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 48),
          LoginBrandHeader(pulseAnimation: _pulseController),
          const SizedBox(height: 52),
          const LoginHeadline(),
          const SizedBox(height: 40),
          LoginFormCard(controller: _controller),
          const SizedBox(height: 24),
          _buildLoginButton(),
          const SizedBox(height: 20),
          _buildDivider(),
          const SizedBox(height: 20),
          BiometricOptions(pulseAnimation: _pulseController),
          const SizedBox(height: 36),
          _buildRegisterRow(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildLoginButton() {
    return ListenableBuilder(
      listenable: _controller,
      builder: (_, __) => LoginButton(
        pulseAnimation: _pulseController,
        isLoading: _controller.isLoading,
        onPressed: _controller.login,
      ),
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: Colors.white12)),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            'OR',
            style: TextStyle(
              color: Color(0xFF5A7A8A),
              fontSize: 10,
              letterSpacing: 3,
              fontFamily: 'monospace',
            ),
          ),
        ),
        Expanded(child: Container(height: 1, color: Colors.white12)),
      ],
    );
  }

  Widget _buildRegisterRow() {
    return Center(
      child: GestureDetector(
        onTap: () {
          // TODO: navigate to register screen
        },
        child: RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: 'NO ACCESS CREDENTIALS?  ',
                style: TextStyle(
                  color: Color(0xFF5A7A8A),
                  fontSize: 11,
                  letterSpacing: 1,
                  fontFamily: 'monospace',
                ),
              ),
              TextSpan(
                text: 'REGISTER',
                style: TextStyle(
                  color: Color(0xFF00FF88),
                  fontSize: 11,
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'monospace',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}