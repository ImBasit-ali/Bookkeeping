import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'dart:async'; // for TimeoutException
import 'package:provider/provider.dart';
import '../../colors/app_colors.dart';
import '../../firebase_services/auth_services.dart';
import '../../pages/home_screen.dart';
import '../../widgets/round_button.dart';

class SignUpScreen extends StatefulWidget {
  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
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

  Future<void> _signUp() async {
    if (_nameController.text.isEmpty || _emailController.text.isEmpty ||
        _passwordController.text.isEmpty || _confirmPasswordController.text.isEmpty) {
      _showErrorSnackBar('Please fill in all fields');
      return;
    }

    if (_passwordController.text != _confirmPasswordController.text) {
      _showErrorSnackBar('Passwords do not match');
      return;
    }

    if (_passwordController.text.length < 6) {
      _showErrorSnackBar('Password must be at least 6 characters');
      return;
    }

    try {
      setState(() => _isLoading = true);
      final authService = Provider.of<AuthService>(context, listen: false);
      UserCredential? result = await authService.createUserWithEmailAndPassword(
          _emailController.text.trim(),
          _passwordController.text
      );

      if (result?.user != null) {
        await result!.user!.updateDisplayName(_nameController.text);
        HapticFeedback.lightImpact();
        _showSuccessSnackBar('Account created successfully!');
        Navigator.pushReplacement(context, PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => DashboardScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(Tween(begin: Offset(1.0, 0.0), end: Offset.zero)),
              child: child,
            );
          },
        ));
      }
    } catch (e) {
      _showErrorSnackBar('Sign up failed: ${e.toString()}');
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
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.primary, AppColors.primaryDark],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 20,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Positioned(
                    left: 16,
                    top: 16,
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.arrow_back_ios, color: Colors.white),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white.withOpacity(0.2),
                        shape: CircleBorder(),
                      ),
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Create Account',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: -0.5,
                          ),
                        ),
                        Text(
                          'Join us today',
                          style: TextStyle(fontSize: 16, color: Colors.white.withOpacity(0.9)),
                        ),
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
                        SizedBox(height: 24),
                        _buildEnhancedTextField(
                          controller: _nameController,
                          label: 'Full Name',
                          hint: 'Enter your full name',
                          icon: Icons.person_outline,
                        ),
                        SizedBox(height: 24),
                        _buildEnhancedTextField(
                          controller: _emailController,
                          label: 'Email Address',
                          hint: 'Enter your email',
                          icon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        SizedBox(height: 24),
                        _buildEnhancedTextField(
                          controller: _passwordController,
                          label: 'Password',
                          hint: 'Create a password',
                          icon: Icons.lock_outline,
                          isPassword: true,
                          obscureText: _obscurePassword,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                              color: AppColors.textSecondary,
                            ),
                            onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                          ),
                        ),
                        SizedBox(height: 24),
                        _buildEnhancedTextField(
                          controller: _confirmPasswordController,
                          label: 'Confirm Password',
                          hint: 'Confirm your password',
                          icon: Icons.lock_outline,
                          isPassword: true,
                          obscureText: _obscureConfirmPassword,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureConfirmPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                              color: AppColors.textSecondary,
                            ),
                            onPressed: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
                          ),
                        ),
                        SizedBox(height: 40),
                        _buildEnhancedButton(
                          text: _isLoading ? 'Creating Account...' : 'Create Account',
                          onPressed: _isLoading ? null : _signUp,
                        ),
                        SizedBox(height: 32),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Already have an account? ', style: TextStyle(color: AppColors.textSecondary)),
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text(
                                'Sign In',
                                style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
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
    bool isPassword = false,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        ),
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
            obscureText: obscureText,
            keyboardType: keyboardType,
            style: TextStyle(fontSize: 16, color: AppColors.textPrimary),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: AppColors.textTertiary),
              prefixIcon: Icon(icon, color: AppColors.textSecondary, size: 22),
              suffixIcon: suffixIcon,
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
        child: Text(
          text,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white, letterSpacing: 0.5),
        ),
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
// 'Sign Up',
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
// child: SingleChildScrollView(
// padding: EdgeInsets.all(30),
// child: Column(
// children: [
// SizedBox(height: 20),
// Text(
// 'Let\'s get started!',
// style: TextStyle(
// fontSize: 24,
// fontWeight: FontWeight.w600,
// color: AppColors.textPrimary,
// ),
// ),
// SizedBox(height: 8),
// Text(
// 'Join now and make bookkeeping simple.',
// style: TextStyle(
// fontSize: 16,
// color: AppColors.textSecondary,
// ),
// textAlign: TextAlign.center,
// ),
// SizedBox(height: 40),
// _buildInputField('Full Name', Icons.person_outline),
// SizedBox(height: 20),
// _buildInputField('Email address', Icons.email_outlined),
// SizedBox(height: 20),
// _buildInputField('Password', Icons.lock_outline, isPassword: true),
// SizedBox(height: 20),
// _buildInputField('Confirm Password', Icons.lock_outline, isPassword: true),
// SizedBox(height: 40),
// // Sign Up Button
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
// 'Sign Up',
// style: TextStyle(
// fontSize: 16,
// fontWeight: FontWeight.w600,
// color: Colors.white,
// ),
// ),
// ),
// ),
// SizedBox(height: 30),
// Row(
// mainAxisAlignment: MainAxisAlignment.center,
// children: [
// Text(
// 'Already have an account? ',
// style: TextStyle(color: AppColors.textSecondary),
// ),
// TextButton(
// onPressed: () => Navigator.pop(context),
// child: Text(
// 'Login',
// style: TextStyle(
// color: AppColors.primary,
// decoration: TextDecoration.underline,
// ),
// ),
// ),
// ],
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

// Widget _buildInputField(String hint, IconData icon, {bool isPassword = false}) {
// return Container(
// decoration: BoxDecoration(
// color: AppColors.surface,
// borderRadius: BorderRadius.circular(12),
// border: Border.all(color: AppColors.border, width: 2),
// ),
// child: TextField(
// obscureText: isPassword,
// decoration: InputDecoration(
// hintText: hint,
// hintStyle: TextStyle(color: Color(0xFFA0AEC0)),
// prefixIcon: Icon(icon, color: AppColors.textSecondary),
// suffixIcon: isPassword ? Icon(Icons.visibility_outlined, color: AppColors.textSecondary) : null,
// border: InputBorder.none,
// contentPadding: EdgeInsets.all(16),
// ),
// ),
// );
// }
// }