import 'package:crm/constants/app_colors.dart';
import 'package:crm/constants/app_strings.dart';
import 'package:crm/modules/home/home_screen.dart';
import 'package:crm/modules/onboarding/onboarding_screen.dart';
import 'package:crm/services/session_service.dart';
import 'package:crm/widgets/asset_image_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


/// First screen: shows the logo, then opens Home or Onboarding.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
  AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..forward();
  late final Animation<double> _fade =
  CurvedAnimation(parent: _controller, curve: Curves.easeOut);
  late final Animation<double> _scale = Tween(begin: 0.85, end: 1.0)
      .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    // Keep the splash visible for at least 1.8 seconds.
    final delay = Future<void>.delayed(const Duration(milliseconds: 1800));
    var loggedIn = false;
    try {
      loggedIn = await SessionService.isLoggedIn();
    } catch (e) {
      debugPrint('Could not read session: $e');
    }
    await delay;
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, __, ___) =>
        loggedIn ? const HomeScreen() : const OnboardingScreen(),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.light,
    child: Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.brand, Color(0xFF29B6F6)],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fade,
            child: Column(
              children: [
                const Spacer(flex: 3),
                ScaleTransition(
                  scale: _scale,
                  child: Container(
                    width: 150,
                    height: 150,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: const [
                        BoxShadow(
                            color: Color(0x33000000), blurRadius: 24, offset: Offset(0, 10)),
                      ],
                    ),
                    child: const AssetImageBox(AppStrings.logo),
                  ),
                ),
                const SizedBox(height: 28),
                const Text(AppStrings.appName,
                    style: TextStyle(
                        color: Colors.white, fontSize: 28, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                const Text('Call Management CRM',
                    style: TextStyle(color: Colors.white70, fontSize: 14)),
                const Spacer(flex: 3),
                const SizedBox.square(
                  dimension: 24,
                  child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white),
                ),
                const SizedBox(height: 20),
                const Text(AppStrings.version,
                    style: TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}