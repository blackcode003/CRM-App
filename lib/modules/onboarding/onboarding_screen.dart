
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../widgets/asset_image_box.dart';
import '../../widgets/corner_circle.dart';
import '../auth/login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _pages = [
    (
    image: 'assets/images/onboarding_1.jpg',
    title: 'Call Management CRM',
    text: '${AppStrings.appName} brings calls, customers and results together in one simple app',
    ),
    (
    image: 'assets/images/onboarding_2.png',
    title: 'Real Time Call Analytics',
    text: 'See how your team is doing and turn more calls into wins',
    ),
    (
    image: 'assets/images/onboarding_3.jpg',
    title: 'Interaction History',
    text: 'Every call, email and WhatsApp chat with a customer in one place',
    ),
    (
    image: 'assets/images/onboarding_4.png',
    title: 'Advanced Caller ID',
    text: 'Know who the customer is before the conversation starts',
    ),
    (
    image: 'assets/images/onboarding_5.jpg',
    title: 'Track Live Team Activity',
    text: 'Check who is on a call, idle, on break or logged in',
    ),
  ];

  final _controller = PageController();
  int _index = 0;

  bool get _isLast => _index == _pages.length - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openLogin() => Navigator.pushReplacement(
      context, MaterialPageRoute(builder: (_) => const LoginScreen()));

  void _next() {
    if (_isLast) {
      _openLogin();
    } else {
      _controller.nextPage(
          duration: const Duration(milliseconds: 350), curve: Curves.easeInOut);
    }
  }

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.dark,
    child: Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          const CornerCircle(),
          SafeArea(
            child: Column(
              children: [
                _header(),
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: _pages.length,
                    onPageChanged: (i) => setState(() => _index = i),
                    itemBuilder: (_, i) => _page(i),
                  ),
                ),
                const SizedBox(height: 20),
                _dots(),
                const SizedBox(height: 16),
                _nextButton(),
                const SizedBox(height: 48),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  Widget _header() => Padding(
    padding: const EdgeInsets.fromLTRB(20, 24, 8, 0),
    child: Row(
      children: [
        const AssetImageBox(AppStrings.logo, width: 104, height: 40),
        const Spacer(),
        // Hidden (but keeps its space) on the last page.
        Visibility(
          visible: !_isLast,
          maintainSize: true,
          maintainAnimation: true,
          maintainState: true,
          child: TextButton(
            onPressed: _openLogin,
            child: const Text('Skip',
                style: TextStyle(fontSize: 14, color: Color(0xFF6B6B6B))),
          ),
        ),
      ],
    ),
  );

  Widget _page(int i) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Expanded(child: AssetImageBox(_pages[i].image, width: double.infinity)),
        const SizedBox(height: 8),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(_pages[i].title,
              style: const TextStyle(
                  fontSize: 23, fontWeight: FontWeight.w700, color: AppColors.heading)),
        ),
        const SizedBox(height: 6),
        // Fixed height keeps titles level on every page.
        SizedBox(
          height: 48,
          child: Text(_pages[i].text,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: const TextStyle(fontSize: 15, height: 1.4, color: AppColors.subtitle)),
        ),
      ],
    ),
  );

  Widget _dots() => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      for (var i = 0; i < _pages.length; i++)
        AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: i == _index ? 14 : 5,
          height: 5,
          decoration: BoxDecoration(
            color: i == _index ? AppColors.brand : AppColors.brandFaded,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
    ],
  );

  Widget _nextButton() => SizedBox.square(
    dimension: 88,
    child: Stack(
      alignment: Alignment.center,
      children: [
        SizedBox.square(
          dimension: 86,
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: (_index + 1) / _pages.length),
            duration: const Duration(milliseconds: 350),
            builder: (_, value, __) => CircularProgressIndicator(
              value: value,
              strokeWidth: 2,
              color: AppColors.brand,
              backgroundColor: const Color(0xFFE8E8E8),
            ),
          ),
        ),
        Container(
          width: 64,
          height: 64,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppColors.brandGradient,
          ),
          child: IconButton(
            tooltip: _isLast ? 'Get started' : 'Next',
            color: Colors.white,
            iconSize: 28,
            icon: Icon(_isLast ? Icons.rocket_launch_outlined : Icons.arrow_forward),
            onPressed: _next,
          ),
        ),
      ],
    ),
  );
}