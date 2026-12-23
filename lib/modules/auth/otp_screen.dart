import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../services/auth_service.dart';
import '../../services/session_service.dart';
import '../../widgets/app_button.dart';
import '../../widgets/asset_image_box.dart';
import '../../widgets/corner_circle.dart';
import '../permission/permission_screen.dart';

class OtpScreen extends StatefulWidget {
  final String mobile;
  const OtpScreen({super.key, required this.mobile});
  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _otp = TextEditingController();
  bool _hidden = true, _loading = false;

  @override
  void dispose() {
    _otp.dispose();
    super.dispose();
  }

  void _message(String text) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(text)));

  Future<void> _signIn() async {
    if (_loading) return;
    if (_otp.text.length != 6) {
      _message('Enter the 6 digit OTP');
      return;
    }
    setState(() => _loading = true);
    final ok = await AuthService().verifyOtp(widget.mobile, _otp.text);
    if (!mounted) return;
    setState(() => _loading = false);
    if (ok) {
      await SessionService.login(widget.mobile);
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const PermissionScreen()),
              (_) => false);
    } else {
      _message('Wrong OTP');
    }
  }

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(6),
    borderSide: BorderSide(color: color),
  );

  Widget _link(String text, VoidCallback onTap) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(text,
          style: const TextStyle(color: AppColors.link, fontWeight: FontWeight.w700)),
    ),
  );

  Widget _label(String text, String action, VoidCallback onTap) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text, style: const TextStyle(color: AppColors.subtitle)),
        _link(action, onTap),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.dark,
    child: Scaffold(
      backgroundColor: const Color(0xFFF9FBFE),
      body: Stack(
        fit: StackFit.expand,
        children: [
          const Stack(children: [CornerCircle()]),
          SafeArea(
            child: Column(
              children: [
                Expanded(child: _form()),
                _terms(),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  Widget _form() => ListView(
    padding: const EdgeInsets.fromLTRB(16, 32, 16, 16),
    children: [
      const Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: EdgeInsets.only(left: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              AssetImageBox(AppStrings.logo, width: 104, height: 40),
              Text(AppStrings.version,
                  style: TextStyle(color: AppColors.subtitle, fontSize: 13)),
            ],
          ),
        ),
      ),
      const SizedBox(height: 40),
      const Text('Welcome Back,',
          style: TextStyle(
              fontSize: 21, fontWeight: FontWeight.w700, color: AppColors.subtitle)),
      const SizedBox(height: 10),
      const Text(AppStrings.userName,
          style: TextStyle(
              fontSize: 25, fontWeight: FontWeight.w700, color: AppColors.subtitle)),
      const SizedBox(height: 20),
      const Text('Enter your OTP to sign in.',
          style: TextStyle(fontSize: 18, color: AppColors.subtitle)),
      const SizedBox(height: 32),
      _label('Mobile Number', 'Change', () => Navigator.pop(context)),
      _mobileBox(),
      const SizedBox(height: 16),
      _label('OTP', 'Resend OTP',
              () => _message('Demo OTP is ${AppStrings.demoOtp}')),
      TextField(
        controller: _otp,
        autofocus: true,
        obscureText: _hidden,
        keyboardType: TextInputType.number,
        onSubmitted: (_) => _signIn(),
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(6),
        ],
        decoration: InputDecoration(
          enabledBorder: _border(AppColors.fieldBorder),
          focusedBorder: _border(AppColors.brand),
          suffixIcon: IconButton(
            color: AppColors.brand,
            icon: Icon(_hidden ? Icons.visibility : Icons.visibility_off),
            onPressed: () => setState(() => _hidden = !_hidden),
          ),
        ),
      ),
      const SizedBox(height: 16),
      AppButton(
          label: 'Sign In', showArrow: false, loading: _loading, onPressed: _signIn),
      const SizedBox(height: 12),
      const Text('Demo OTP: ${AppStrings.demoOtp}',
          textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted)),
    ],
  );

  Widget _mobileBox() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
    decoration: BoxDecoration(
      color: const Color(0xFFEFEFEF),
      border: Border.all(color: AppColors.fieldBorder),
      borderRadius: BorderRadius.circular(6),
    ),
    child: Row(
      children: [
        const Text('🇮🇳', style: TextStyle(fontSize: 26)),
        const SizedBox(width: 12),
        Text('+91   ${widget.mobile}',
            style: const TextStyle(fontSize: 16, color: AppColors.heading)),
      ],
    ),
  );

  Widget _terms() => const Padding(
    padding: EdgeInsets.fromLTRB(32, 8, 32, 20),
    child: Text.rich(
      TextSpan(
        text: 'By clicking on Sign In, I accept the ',
        children: [
          TextSpan(text: 'Terms & Conditions', style: TextStyle(color: AppColors.brand)),
          TextSpan(text: ' & '),
          TextSpan(text: 'Privacy Policy', style: TextStyle(color: AppColors.brand)),
        ],
      ),
      textAlign: TextAlign.center,
      style: TextStyle(color: AppColors.subtitle, fontSize: 13, height: 1.5),
    ),
  );
}