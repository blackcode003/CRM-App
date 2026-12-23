import '../constants/app_strings.dart';

/// Demo only: no SMS is sent. Replace with a real OTP service.
class AuthService {
  Future<bool> verifyOtp(String mobile, String otp) async {
    await Future.delayed(const Duration(milliseconds: 700));
    return mobile.length == 10 && otp == AppStrings.demoOtp;
  }
}