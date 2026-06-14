import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../logic/provider/auth_provider.dart';
import '../widgets/green_button.dart';
import 'main_wrapper.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _agreedToTerms = false;

  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero).animate(
        CurvedAnimation(parent: _animController, curve: Curves.easeOutBack));
    _animController.forward();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _animController.dispose();
    super.dispose();
  }

  InputDecoration _fieldDecoration({required String hint, required IconData icon, Widget? suffix}) {
    return InputDecoration(
      prefixIcon: Icon(icon, color: const Color(0xFF1B4332), size: 20),
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.6),
      suffixIcon: suffix,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: Color(0xFF2D6A4F), width: 1.5),
      ),
      errorStyle: const TextStyle(fontSize: 11),
      errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: const BorderSide(color: Colors.red, width: 1)),
      focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: const BorderSide(color: Colors.red, width: 1.5)),
    );
  }

  /*
   * Pattern Validation Metric.
   * Compiles scalar evaluation marks using continuous regular expressions over
   * localized text feeds to confirm cryptographic complexity bounds.
   */
  int _passwordStrength(String p) {
    int score = 0;
    if (p.length >= 8) score++;
    if (p.contains(RegExp(r'[A-Z]'))) score++;
    if (p.contains(RegExp(r'[0-9]'))) score++;
    if (p.contains(RegExp(r'[!@#$%^&*]'))) score++;
    return score;
  }

  /*
   * Mutation Pipeline Dispatcher.
   * Directs collected identity strings toward downstream authorization modules,
   * enforcing defensive validation gates prior to issuing state shifts.
   */
  Future<void> _handleRegister(AuthProvider auth) async {
    if (!_agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please agree to the Terms & Privacy Policy'),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }

    if (!_formKey.currentState!.validate()) return;

    final success = await auth.register(
      _nameController.text.trim(),
      _emailController.text.trim(),
      _passwordController.text.trim(),
    );

    if (!mounted) return;

    if (success) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainWrapper()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Registration Failed. Email might be registered.'),
          backgroundColor: Colors.red.shade700,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F9F6),
      body: Stack(
        children: [
          /*
           * Static Layout Background Wrapper.
           * Loads graphical resources behind absolute relative position thresholds
           * blended via transparency color tables.
           */
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.45,
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1518531933037-91b2f5f229cc?q=80&w=600'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.4),
                      Colors.transparent,
                      const Color(0xFFF4F9F6).withValues(alpha: 0.8),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(28, 60, 28, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Create\nAccount',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 42,
                              fontWeight: FontWeight.w900,
                              height: 1.1,
                              shadows: [Shadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 3))]
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: MediaQuery.of(context).size.height * 0.08),

                  /*
                   * Composited Glassmorphic UI Card.
                   * Couples curved entrance path parameters with BackdropFilter instances
                   * to achieve realtime background image refraction values.
                   */
                  FadeTransition(
                    opacity: _fadeAnim,
                    child: SlideTransition(
                      position: _slideAnim,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(32),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.75),
                                borderRadius: BorderRadius.circular(32),
                                border: Border.all(color: Colors.white.withValues(alpha: 0.4), width: 1.5),
                              ),
                              child: Form(
                                key: _formKey,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Sign Up',
                                      style: TextStyle(color: Color(0xFF1B4332), fontSize: 24, fontWeight: FontWeight.bold),
                                    ),
                                    Text('Join us to take perfect care of your plants', style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
                                    const SizedBox(height: 24),

                                    TextFormField(
                                      controller: _nameController,
                                      decoration: _fieldDecoration(hint: 'Full Name', icon: Icons.person_outline_rounded),
                                      validator: (v) => (v == null || v.isEmpty) ? 'Please enter your name' : null,
                                    ),
                                    const SizedBox(height: 16),

                                    TextFormField(
                                      controller: _emailController,
                                      keyboardType: TextInputType.emailAddress,
                                      decoration: _fieldDecoration(hint: 'Email address', icon: Icons.mail_outline_rounded),
                                      validator: (v) => (v == null || v.isEmpty) ? 'Please enter your email' : (!RegExp(r'^[\w-.]+@[\w-]+\.\w+$').hasMatch(v) ? 'Enter a valid email address' : null),
                                    ),
                                    const SizedBox(height: 16),

                                    TextFormField(
                                      controller: _passwordController,
                                      obscureText: _obscurePassword,
                                      onChanged: (_) => setState(() {}),
                                      decoration: _fieldDecoration(
                                        hint: 'Password',
                                        icon: Icons.lock_outline_rounded,
                                        suffix: IconButton(
                                          icon: Icon(_obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: Colors.grey.shade600, size: 20),
                                          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                                        ),
                                      ),
                                      validator: (v) => (v == null || v.isEmpty) ? 'Please enter a password' : (v.length < 6 ? 'Password must be at least 6 characters' : null),
                                    ),

                                    _buildStrengthBar(),
                                    const SizedBox(height: 16),

                                    TextFormField(
                                      controller: _confirmPasswordController,
                                      obscureText: _obscureConfirm,
                                      decoration: _fieldDecoration(
                                        hint: 'Confirm password',
                                        icon: Icons.lock_outline_rounded,
                                        suffix: IconButton(
                                          icon: Icon(_obscureConfirm ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: Colors.grey.shade600, size: 20),
                                          onPressed: () => setState(() => _obscureConfirm = !_obscureConfirm),
                                        ),
                                      ),
                                      validator: (v) => (v == null || v.isEmpty) ? 'Please confirm your password' : (v != _passwordController.text ? 'Passwords do not match' : null),
                                    ),
                                    const SizedBox(height: 16),

                                    _buildTermsCheckbox(),
                                    const SizedBox(height: 26),

                                    GreenButton(
                                      label: 'Create Account',
                                      isLoading: auth.isLoading,
                                      onPressed: () => _handleRegister(auth),
                                    ),
                                    const SizedBox(height: 24),

                                    Center(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text('Already have an account? ', style: TextStyle(color: Colors.grey.shade700, fontSize: 14)),
                                          GestureDetector(
                                            onTap: () => Navigator.pop(context),
                                            child: const Text('Sign In', style: TextStyle(color: Color(0xFF1B4332), fontWeight: FontWeight.bold, fontSize: 14)),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 36),
                ],
              ),
            ),
          ),

          /*
           * Stack-Level Navigational Override.
           * Places transactional gesture elements beneath the main overlay tree limits,
           * preserving active interaction channels across independent platform frame cycles.
           */
          Positioned(
            top: 0,
            left: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(top: 12, left: 20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                    child: Container(
                      color: Colors.white.withValues(alpha: 0.2),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /*
   * Segmented Dynamic Bar Builder.
   * Distributes conditional evaluation index slots down a fixed geometric flex list
   * mapped against shifting password score keys.
   */
  Widget _buildStrengthBar() {
    if (_passwordController.text.isEmpty) return const SizedBox.shrink();
    final score = _passwordStrength(_passwordController.text);
    final colors = [Colors.transparent, Colors.red.shade400, Colors.orange.shade400, Colors.blue.shade400, const Color(0xFF2D6A4F)];
    return Padding(
        padding: const EdgeInsets.only(top: 10.0),
        child: Row(
            children: List.generate(4, (i) => Expanded(
                child: Container(
                    margin: EdgeInsets.only(right: i < 3 ? 4 : 0),
                    height: 4,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(4), color: i < score ? colors[score] : Colors.grey.shade300)
                )
            ))
        )
    );
  }
  /*
   * Reactive Agreement Controller Component.
   * Rewrites internal logic indicators upon tapping layout parameters, triggering quick
   * color transforms via an AnimatedContainer instance.
   */
  Widget _buildTermsCheckbox() {
    return GestureDetector(
      onTap: () => setState(() => _agreedToTerms = !_agreedToTerms),
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: _agreedToTerms ? const Color(0xFF2D6A4F) : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: _agreedToTerms ? const Color(0xFF2D6A4F) : Colors.grey.shade500,
                width: 2,
              ),
            ),
            child: _agreedToTerms
                ? const Icon(Icons.check, size: 14, color: Colors.white)
                : const SizedBox(width: 14, height: 14),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text('I agree to the Terms & Privacy Policy', style: TextStyle(color: Colors.grey.shade800, fontSize: 13, fontWeight: FontWeight.w600))),
        ],
      ),
    );
  }
}