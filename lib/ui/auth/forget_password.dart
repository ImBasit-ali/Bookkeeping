import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../colors/app_colors.dart';
import '../../firebase_services/auth_services.dart';
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  _ForgotPasswordScreenState createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Future<void> _resetPassword() async {
    if (_emailController.text.isEmpty) {
      _showErrorSnackBar('Please enter your email address');
      return;
    }

    try {
      setState(() => _isLoading = true);
      final authService = Provider.of<AuthService>(context, listen: false);
      await authService.sendPasswordResetEmail(_emailController.text.trim());

      HapticFeedback.lightImpact();
      _showSuccessSnackBar('Password reset email sent! Check your inbox.');

      Future.delayed(Duration(seconds: 2), () {
        Navigator.pop(context);
      });
    } catch (e) {
      _showErrorSnackBar('Failed to send reset email: ${e.toString()}');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 160,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [AppColors.primary, AppColors.primaryDark]),
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(32), bottomRight: Radius.circular(32)),
                boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 20, offset: Offset(0, 8))],
              ),
              child: Stack(
                children: [
                  Positioned(
                    left: 16,
                    top: 16,
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.arrow_back_ios, color: Colors.white),
                      style: IconButton.styleFrom(backgroundColor: Colors.white.withOpacity(0.2), shape: CircleBorder()),
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(16)),
                          child: Icon(Icons.lock_reset, size: 32, color: Colors.white),
                        ),
                        SizedBox(height: 16),
                        Text('Reset Password', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: -0.5)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: 32),
                      Text('Forgot your password?', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.textPrimary), textAlign: TextAlign.center),
                      SizedBox(height: 12),
                      Text('Enter your email address and we\'ll send you a link to reset your password.', style: TextStyle(fontSize: 16, color: AppColors.textSecondary, height: 1.5), textAlign: TextAlign.center),
                      SizedBox(height: 48),
                      _buildEnhancedTextField(
                        controller: _emailController,
                        label: 'Email Address',
                        hint: 'Enter your email',
                        icon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 40),
                      _buildEnhancedButton(
                        text: _isLoading ? 'Sending...' : 'Send Reset Link',
                        onPressed: _isLoading ? null : _resetPassword,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEnhancedTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border, width: 1.5),
            boxShadow: [BoxShadow(color: AppColors.shadowLight, blurRadius: 8, offset: Offset(0, 2))],
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            style: TextStyle(fontSize: 16, color: AppColors.textPrimary),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: AppColors.textTertiary),
              prefixIcon: Icon(icon, color: AppColors.textSecondary, size: 22),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEnhancedButton({required String text, required VoidCallback? onPressed}) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [AppColors.primary, AppColors.primaryDark]),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.4), blurRadius: 12, offset: Offset(0, 6))],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: Text(text, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white, letterSpacing: 0.5)),
      ),
    );
  }
}
// child: Column(
// children: [
// // Status Bar
// Container(
// padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
// color: Color(0xFF1A202C),
// child: SafeArea(
// bottom: false,
// child: Row(
// mainAxisAlignment: MainAxisAlignment.spaceBetween,
// children: [
// Text('9:49', style: TextStyle(color: Colors.white, fontSize: 14)),
// Row(
// children: [
// Icon(Icons.signal_cellular_4_bar, color: Colors.white, size: 16),
// SizedBox(width: 4),
// Icon(Icons.wifi, color: Colors.white, size: 16),
// SizedBox(width: 4),
// Icon(Icons.battery_full, color: Colors.white, size: 16),
// ],
// ),
// ],
// ),
// ),
// ),
// // Header
// Container(
// decoration: BoxDecoration(
// gradient: LinearGradient(
// begin: Alignment.topLeft,
// end: Alignment.bottomRight,
// colors: [AppColors.primary, AppColors.primaryDark],
// ),
// ),
// padding: EdgeInsets.all(20),
// child: Row(
// children: [
// IconButton(
// onPressed: () => Navigator.pop(context),
// icon: Icon(Icons.arrow_back, color: Colors.white),
// ),
// Expanded(
// child: Center(
// child: Text(
// 'Forgot Password',
// style: TextStyle(
// fontSize: 20,
// fontWeight: FontWeight.w600,
// color: Colors.white,
// ),
// ),
// ),
// ),
// SizedBox(width: 48),
// ],
// ),
// ),
// // Content
// Expanded(
// child: Padding(
// padding: EdgeInsets.all(30),
// child: Column(
// children: [
// SizedBox(height: 40),
// Text(
// 'Oops, can\'t remember your password?',
// style: TextStyle(
// fontSize: 24,
// fontWeight: FontWeight.w600,
// color: AppColors.textPrimary,
// ),
// textAlign: TextAlign.center,
// ),
// SizedBox(height: 8),
// Text(
// 'Let\'s fix that in a few seconds.',
// style: TextStyle(
// fontSize: 16,
// color: AppColors.textSecondary,
// ),
// textAlign: TextAlign.center,
// ),
// SizedBox(height: 40),
// // Email Field
// Container(
// decoration: BoxDecoration(
// color: AppColors.surface,
// borderRadius: BorderRadius.circular(12),
// border: Border.all(color: AppColors.border, width: 2),
// ),
// child: TextField(
// decoration: InputDecoration(
// hintText: 'Email address',
// hintStyle: TextStyle(color: Color(0xFFA0AEC0)),
// prefixIcon: Icon(Icons.email_outlined, color: AppColors.textSecondary),
// border: InputBorder.none,
// contentPadding: EdgeInsets.all(16),
// ),
// ),
// ),
// SizedBox(height: 40),
// // Send Code Button
// Container(
// width: double.infinity,
// height: 50,
// decoration: BoxDecoration(
// gradient: LinearGradient(
// begin: Alignment.topLeft,
// end: Alignment.bottomRight,
// colors: [AppColors.primary, AppColors.primaryDark],
// ),
// borderRadius: BorderRadius.circular(12),
// boxShadow: [
// BoxShadow(
// color: AppColors.primary.withOpacity(0.3),
// blurRadius: 8,
// offset: Offset(0, 4),
// ),
// ],
// ),
// child: ElevatedButton(
// onPressed: () {},
// style: ElevatedButton.styleFrom(
// backgroundColor: Colors.transparent,
// shadowColor: Colors.transparent,
// shape: RoundedRectangleBorder(
// borderRadius: BorderRadius.circular(12),
// ),
// ),
// child: Text(
// 'Send Code',
// style: TextStyle(
// fontSize: 16,
// fontWeight: FontWeight.w600,
// color: Colors.white,
// ),
// ),
// ),
// ),
// ],
// ),
// ),
// ),
// ],
// ),
// ),
// );
// }
// }