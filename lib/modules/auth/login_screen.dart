import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../widgets/app_button.dart';
import '../../widgets/asset_image_box.dart';
import '../../widgets/corner_circle.dart';
import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _mobile = TextEditingController();

  @override
  void dispose() {
    _mobile.dispose();
    super.dispose();
  }

  void _getStarted() {
    if (_mobile.text.length != 10) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Enter a 10 digit phone number')));
      return;
    }
    FocusScope.of(context).unfocus();
    Navigator.push(context,
        MaterialPageRoute(builder: (_) => OtpScreen(mobile: _mobile.text)));
  }

  OutlineInputBorder get _border => OutlineInputBorder(
    borderRadius: BorderRadius.circular(6),
    borderSide: const BorderSide(color: AppColors.fieldBorder),
  );

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.dark,
    child: Scaffold(
      backgroundColor: const Color(0xFFF9FBFE),
      body: Stack(
        children: [
          const CornerCircle(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 32, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AssetImageBox(AppStrings.logo, width: 104, height: 40),
                        Text(AppStrings.version,
                            style: TextStyle(color: AppColors.subtitle, fontSize: 13)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  AssetImageBox(
                    AppStrings.loginImage,
                    width: double.infinity,
                    height: MediaQuery.sizeOf(context).height * 0.34,
                  ),
                  const SizedBox(height: 24),
                  const Text('${AppStrings.appName} Call Management CRM',
                      style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.w700,
                          color: AppColors.heading)),
                  const SizedBox(height: 20),
                  _phoneField(),
                  const SizedBox(height: 16),
                  AppButton(label: 'Get Started', onPressed: _getStarted),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _phoneField() => TextField(
    controller: _mobile,
    keyboardType: TextInputType.phone,
    onSubmitted: (_) => _getStarted(),
    inputFormatters: [
      FilteringTextInputFormatter.digitsOnly,
      LengthLimitingTextInputFormatter(10),
    ],
    decoration: InputDecoration(
      hintText: 'Enter your phone number',
      hintStyle: const TextStyle(color: Color(0xFF7A8292)),
      contentPadding: const EdgeInsets.symmetric(vertical: 18),
      enabledBorder: _border,
      focusedBorder: _border.copyWith(
          borderSide: const BorderSide(color: AppColors.brand)),
      prefixIcon: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('🇮🇳', style: TextStyle(fontSize: 26)),
            SizedBox(width: 10),
            Text('+91',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.heading)),
          ],
        ),
      ),
    ),
  );
}