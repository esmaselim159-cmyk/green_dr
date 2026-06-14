import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../logic/provider/auth_provider.dart';
import '../../logic/provider/theme_provider.dart';
import '../../logic/provider/language_provider.dart';
import '../widgets/green_button.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  /*
   * Dynamic Input Decoration Factory.
   * Generates input styles dynamically responding to the current application theme context
   * to guarantee consistent visual contrast across dark and light modes.
   */
  InputDecoration _dialogFieldDecoration({
    required String hint,
    required IconData icon,
    required bool isDarkMode,
  }) {
    return InputDecoration(
      prefixIcon: Icon(icon, color: isDarkMode ? const Color(0xFF52B788) : const Color(0xFF1B4332), size: 20),
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
      filled: true,
      fillColor: isDarkMode ? const Color(0xFF2C2C2C) : Colors.grey.shade100,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: isDarkMode ? const Color(0xFF52B788) : const Color(0xFF2D6A4F), width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    /*
     * Reactive Provider Consumer Stream.
     * Establishes active data tracking pipelines listening to mutations inside specific ChangeNotifiers.
     */
    final auth = context.watch<AuthProvider>();
    final themeProvider = context.watch<ThemeProvider>();
    final langProvider = context.watch<LanguageProvider>();
    final user = auth.currentUser;
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF4F9F6),
      appBar: AppBar(
        title: Text(
          'Settings',
          style: TextStyle(
            color: isDark ? Colors.white : const Color(0xFF1B4332),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: isDark ? Colors.white : const Color(0xFF1B4332),
            size: 18,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Account Profile', themeProvider),
            const SizedBox(height: 10),
            _buildSettingsCard(
              themeProvider: themeProvider,
              children: [
                _buildSettingItem(
                  icon: Icons.person_outline_rounded,
                  title: 'Edit Profile Info',
                  subtitle: user != null ? '${user.name} • ${user.email}' : 'Update your personal details',
                  onTap: () => _showEditProfileDialog(context, auth, isDark),
                  themeProvider: themeProvider,
                ),
                _buildDivider(),
                _buildSettingItem(
                  icon: Icons.lock_outline_rounded,
                  title: 'Change Password',
                  subtitle: 'Update your security credentials',
                  onTap: () => _showChangePasswordDialog(context, isDark),
                  themeProvider: themeProvider,
                ),
                _buildDivider(),
                _buildSettingItem(
                  icon: Icons.delete_outline_rounded,
                  title: langProvider.translate('deleteAccount'),
                  subtitle: 'Permanently remove your data',
                  onTap: () => _showDeleteAccountDialog(context, langProvider, isDark),
                  isDangerous: true,
                  themeProvider: themeProvider,
                ),
              ],
            ),

            const SizedBox(height: 24),

            _buildSectionTitle('App Preferences', themeProvider),
            const SizedBox(height: 10),
            _buildSettingsCard(
              themeProvider: themeProvider,
              children: [
                _buildSettingItem(
                  icon: Icons.language_rounded,
                  title: langProvider.translate('language'),
                  subtitle: langProvider.currentLanguage,
                  onTap: () => _showLanguageBottomSheet(context, langProvider, isDark),
                  themeProvider: themeProvider,
                ),
                _buildDivider(),
                SwitchListTile(
                  activeColor: const Color(0xFF2D6A4F),
                  activeTrackColor: const Color(0xFF52B788),
                  secondary: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1B4332).withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
                      color: isDark ? Colors.white : const Color(0xFF1B4332),
                      size: 20,
                    ),
                  ),
                  title: Text(
                    langProvider.translate('darkMode'),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14.5,
                      color: isDark ? Colors.white : const Color(0xFF1B4332),
                    ),
                  ),
                  subtitle: Text(
                    isDark ? 'Dark theme enabled' : 'Light theme enabled',
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 11.5,
                    ),
                  ),
                  value: isDark,
                  onChanged: (bool value) {
                    themeProvider.toggleTheme(value);
                  },
                ),
              ],
            ),

            const SizedBox(height: 36),

            GreenButton(
              label: langProvider.translate('logout'),
              isLoading: auth.isLoading,
              onPressed: () {
                _showLogoutConfirmationDialog(context, auth, langProvider, isDark);
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, ThemeProvider themeProvider) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0),
      child: Text(
        title,
        style: TextStyle(
          color: themeProvider.isDarkMode ? const Color(0xFF52B788) : const Color(0xFF2D6A4F),
          fontWeight: FontWeight.bold,
          fontSize: 13,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildSettingsCard({required List<Widget> children, required ThemeProvider themeProvider}) {
    return Container(
      decoration: BoxDecoration(
        color: themeProvider.isDarkMode ? const Color(0xFF1E1E1E) : Colors.white.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: themeProvider.isDarkMode ? Colors.white10 : Colors.white.withValues(alpha: 0.6),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool isDangerous = false,
    required ThemeProvider themeProvider,
  }) {
    final mainColor = isDangerous
        ? Colors.red.shade700
        : (themeProvider.isDarkMode ? Colors.white : const Color(0xFF1B4332));

    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDangerous
              ? Colors.red.withValues(alpha: 0.08)
              : const Color(0xFF1B4332).withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: isDangerous ? Colors.red.shade400 : mainColor,
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14.5,
          color: mainColor,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          color: isDangerous ? Colors.red.withValues(alpha: 0.6) : Colors.grey.shade500,
          fontSize: 11.5,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios_rounded,
        color: isDangerous ? Colors.red.withValues(alpha: 0.3) : Colors.grey.shade400,
        size: 12,
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: Colors.grey.withValues(alpha: 0.06),
      indent: 56,
    );
  }

  /*
   * UI Blur Filters (BackdropFilter).
   * Implements high-end aesthetic layout blurs behind asynchronous alert components.
   */
  void _showEditProfileDialog(BuildContext context, AuthProvider auth, bool isDarkMode) {
    final nameController = TextEditingController(text: auth.currentUser?.name);
    final phoneController = TextEditingController(text: auth.currentUser?.phone);

    showDialog(
      context: context,
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: AlertDialog(
          backgroundColor: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          title: Text(
            'Edit Profile',
            style: TextStyle(color: isDarkMode ? Colors.white : const Color(0xFF1B4332), fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameController,
                style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
                decoration: _dialogFieldDecoration(hint: 'Full Name', icon: Icons.person_outline_rounded, isDarkMode: isDarkMode),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
                decoration: _dialogFieldDecoration(hint: 'Phone Number', icon: Icons.phone_android_rounded, isDarkMode: isDarkMode),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            TextButton(
              onPressed: () {
                auth.updateUserData(
                  name: nameController.text.trim(),
                  phone: phoneController.text.trim(),
                );
                Navigator.pop(context);
              },
              child: Text(
                'Save Changes',
                style: TextStyle(color: isDarkMode ? const Color(0xFF52B788) : const Color(0xFF2D6A4F), fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /*
   * Form-Level State Validation.
   * Utilizes an explicit GlobalKey<FormState> configuration to validate individual text forms
   * asynchronously prior to committing remote API updates.
   */
  void _showChangePasswordDialog(BuildContext context, bool isDarkMode) {
    final auth = context.read<AuthProvider>();
    final formKey = GlobalKey<FormState>();
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: !auth.isLoading,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
              child: AlertDialog(
                backgroundColor: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                title: Text(
                  'Change Password',
                  style: TextStyle(color: isDarkMode ? Colors.white : const Color(0xFF1B4332), fontWeight: FontWeight.bold),
                ),
                content: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        controller: currentPasswordController,
                        obscureText: true,
                        style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
                        decoration: _dialogFieldDecoration(hint: 'Current Password', icon: Icons.lock_open_rounded, isDarkMode: isDarkMode),
                        validator: (v) => (v == null || v.isEmpty) ? 'Enter current password' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: newPasswordController,
                        obscureText: true,
                        style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
                        decoration: _dialogFieldDecoration(hint: 'New Password', icon: Icons.lock_outline_rounded, isDarkMode: isDarkMode),
                        validator: (v) => (v == null || v.length < 6) ? 'Password must be at least 6 characters' : null,
                      ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: auth.isLoading ? null : () => Navigator.pop(context),
                    child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
                  ),
                  TextButton(
                    onPressed: auth.isLoading ? null : () async {
                      if (formKey.currentState!.validate()) {
                        setDialogState(() {});

                        bool success = await auth.changePassword(
                          currentPasswordController.text,
                          newPasswordController.text,
                        );

                        if (context.mounted) {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                success
                                    ? 'Password updated successfully!'
                                    : 'Failed to update password. Try again.',
                              ),
                              backgroundColor: success ? const Color(0xFF2D6A4F) : Colors.red.shade700,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                          );
                        }
                      }
                    },
                    child: auth.isLoading
                        ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Color(0xFF2D6A4F),
                      ),
                    )
                        : Text(
                      'Update',
                      style: TextStyle(color: isDarkMode ? const Color(0xFF52B788) : const Color(0xFF2D6A4F), fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showDeleteAccountDialog(BuildContext context, LanguageProvider langProvider, bool isDarkMode) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(
          langProvider.translate('deleteAccount'),
          style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
        ),
        content: Text(
          langProvider.translate('deleteMsg'),
          style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black87),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(langProvider.translate('cancel'), style: const TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(langProvider.translate('confirm'), style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  /*
   * Navigation Backstack Cleansing Pattern.
   * Flushes the platform linear history cache entirely via pushNamedAndRemoveUntil
   * to guarantee zero security lifecycle leaks upon tearing down authorization states.
   */
  void _showLogoutConfirmationDialog(BuildContext context, AuthProvider auth, LanguageProvider langProvider, bool isDarkMode) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(
          langProvider.translate('logout'),
          style: TextStyle(color: isDarkMode ? Colors.white : const Color(0xFF1B4332), fontWeight: FontWeight.bold),
        ),
        content: Text(
          langProvider.translate('logoutMsg'),
          style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black87),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(langProvider.translate('cancel'), style: const TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              auth.logout();
              Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
            },
            child: Text(
              langProvider.translate('confirm'),
              style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  /*
   * Bottom Sheet Localization Interface.
   * Modulates explicit key definitions to rewrite internationalization context tables reactively.
   */
  void _showLanguageBottomSheet(BuildContext context, LanguageProvider langProvider, bool isDarkMode) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              langProvider.translate('language'),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : const Color(0xFF1B4332),
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              title: Text('English (US)', style: TextStyle(color: isDarkMode ? Colors.white : Colors.black)),
              trailing: langProvider.currentLanguage == 'English'
                  ? const Icon(Icons.check_circle_rounded, color: Color(0xFF2D6A4F))
                  : null,
              onTap: () {
                langProvider.changeLanguage('English');
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('Türkçe', style: TextStyle(color: isDarkMode ? Colors.white : Colors.black)),
              trailing: langProvider.currentLanguage == 'Turkish'
                  ? const Icon(Icons.check_circle_rounded, color: Color(0xFF2D6A4F))
                  : null,
              onTap: () {
                langProvider.changeLanguage('Turkish');
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('العربية', style: TextStyle(color: isDarkMode ? Colors.white : Colors.black)),
              trailing: langProvider.currentLanguage == 'Arabic'
                  ? const Icon(Icons.check_circle_rounded, color: Color(0xFF2D6A4F))
                  : null,
              onTap: () {
                langProvider.changeLanguage('Arabic');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}