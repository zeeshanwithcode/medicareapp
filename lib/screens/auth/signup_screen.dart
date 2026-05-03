import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_input.dart';
import '../../services/auth_service.dart';
import '../profile_creation_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool _isDoctor = false;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _isLoading = false;
  bool _agreeTerms = false;

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _licenseController = TextEditingController();
  final _specializationController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    _licenseController.dispose();
    _specializationController.dispose();
    super.dispose();
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _showSuccess(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Future<void> _signup() async {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();
    final password = _passwordController.text;
    final confirm = _confirmController.text;

    // Validation
    if (name.isEmpty || email.isEmpty || phone.isEmpty || password.isEmpty) {
      _showError('Please fill in all required fields');
      return;
    }

    if (!email.contains('@')) {
      _showError('Please enter a valid email address');
      return;
    }

    if (password.length < 6) {
      _showError('Password must be at least 6 characters');
      return;
    }

    if (password != confirm) {
      _showError('Passwords do not match');
      return;
    }

    if (!_agreeTerms) {
      _showError('Please agree to the Terms of Service');
      return;
    }

    if (_isDoctor) {
      if (_licenseController.text.trim().isEmpty) {
        _showError('Please enter your Medical License ID');
        return;
      }
      if (_specializationController.text.trim().isEmpty) {
        _showError('Please enter your Specialization');
        return;
      }
    }

    setState(() => _isLoading = true);

    try {
      await AuthService.signUpWithEmail(
        email: email,
        password: password,
        name: name,
        phone: phone,
        role: _isDoctor ? 'doctor' : 'patient',
        specialization:
            _isDoctor ? _specializationController.text.trim() : null,
        licenseId: _isDoctor ? _licenseController.text.trim() : null,
      );

      if (!mounted) return;
      _showSuccess('Account created successfully!');

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => const ProfileCreationScreen(),
        ),
        (_) => false,
      );
    } catch (e) {
      _showError(e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Iconsax.arrow_left_2),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),

              Text(
                'Create\nAccount',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
              ).animate().fadeIn(duration: 500.ms).slideX(begin: -0.1, end: 0),

              const SizedBox(height: 8),
              Text(
                'Start your health journey with MediCare AI',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                    ),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 24),

              // User / Doctor toggle
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.cardDark : AppColors.backgroundLight,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color:
                        isDark ? AppColors.dividerDark : AppColors.dividerLight,
                  ),
                ),
                child: Row(
                  children: [
                    _buildToggle('Patient', !_isDoctor, () {
                      setState(() => _isDoctor = false);
                    }),
                    _buildToggle('Doctor', _isDoctor, () {
                      setState(() => _isDoctor = true);
                    }),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms),

              const SizedBox(height: 24),

              AppInput(
                label: 'Full Name',
                hint: 'Enter your full name',
                prefixIcon: Iconsax.user,
                controller: _nameController,
              ).animate().fadeIn(delay: 350.ms),

              const SizedBox(height: 16),

              AppInput(
                label: 'Email',
                hint: 'Enter your email',
                prefixIcon: Iconsax.sms,
                keyboardType: TextInputType.emailAddress,
                controller: _emailController,
              ).animate().fadeIn(delay: 400.ms),

              const SizedBox(height: 16),

              AppInput(
                label: 'Phone',
                hint: 'Enter your phone number',
                prefixIcon: Iconsax.call,
                keyboardType: TextInputType.phone,
                controller: _phoneController,
              ).animate().fadeIn(delay: 450.ms),

              if (_isDoctor) ...[
                const SizedBox(height: 16),
                AppInput(
                  label: 'Medical License ID',
                  hint: 'Enter your medical license number',
                  prefixIcon: Iconsax.document,
                  controller: _licenseController,
                ).animate().fadeIn(duration: 300.ms),

                const SizedBox(height: 16),
                AppInput(
                  label: 'Specialization',
                  hint: 'e.g. Cardiologist, Neurologist',
                  prefixIcon: Iconsax.health,
                  controller: _specializationController,
                ).animate().fadeIn(duration: 300.ms),
              ],

              const SizedBox(height: 16),

              AppInput(
                label: 'Password',
                hint: 'Create a password (min 6 chars)',
                prefixIcon: Iconsax.lock,
                obscureText: _obscurePassword,
                suffixIcon:
                    _obscurePassword ? Iconsax.eye_slash : Iconsax.eye,
                onSuffixTap: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
                controller: _passwordController,
              ).animate().fadeIn(delay: 500.ms),

              const SizedBox(height: 16),

              AppInput(
                label: 'Confirm Password',
                hint: 'Confirm your password',
                prefixIcon: Iconsax.lock_1,
                obscureText: _obscureConfirm,
                suffixIcon: _obscureConfirm ? Iconsax.eye_slash : Iconsax.eye,
                onSuffixTap: () =>
                    setState(() => _obscureConfirm = !_obscureConfirm),
                controller: _confirmController,
              ).animate().fadeIn(delay: 550.ms),

              const SizedBox(height: 16),

              // Terms
              Row(
                children: [
                  Checkbox(
                    value: _agreeTerms,
                    onChanged: (v) => setState(() => _agreeTerms = v ?? false),
                    activeColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'I agree to the Terms of Service & Privacy Policy',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              AppButton(
                text: 'Create Account',
                onPressed: _isLoading ? null : _signup,
                isLoading: _isLoading,
              ).animate().fadeIn(delay: 600.ms),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account? ',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Text(
                      'Sign In',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToggle(String label, bool isActive, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isActive ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isActive
                    ? Colors.white
                    : (Theme.of(context).brightness == Brightness.dark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight),
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
