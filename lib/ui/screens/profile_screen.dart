import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';

import '../../logic/provider/theme_provider.dart';
import '../../logic/provider/language_provider.dart';
import '../../logic/provider/auth_provider.dart';
import 'SettingsScreen.dart'; // يتوافق مع اسم ملفك الحالي

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final List<String> _plantTips = [
    "💧 Tip: Water your plants early in the morning to reduce evaporation.",
    "☀️ Tip: High-light plants need at least 6 hours of direct sunlight daily.",
    "🌿 Tip: Wipe plant leaves with a damp cloth to help them photosynthesize better.",
    "🚫 Tip: Overwatering is the number one cause of houseplant death.",
    "🪴 Tip: Make sure your pots have good drainage holes to avoid root rot.",
  ];

  late String _currentTip;
  File? _profileImage;
  bool _notificationsEnabled = true;
  bool _wateringRemindersEnabled = true;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _currentTip = _plantTips[Random().nextInt(_plantTips.length)];
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Color(0xFF2D6A4F)),
              title: const Text('Take Photo', style: TextStyle(fontWeight: FontWeight.bold)),
              onTap: () {
                Navigator.pop(context);
                _pickImageFromCamera();
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library, color: Color(0xFF2D6A4F)),
              title: const Text('Choose from Gallery', style: TextStyle(fontWeight: FontWeight.bold)),
              onTap: () {
                Navigator.pop(context);
                _pickImage();
              },
            ),
            if (_profileImage != null)
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: const Text('Delete Photo', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    _profileImage = null;
                  });
                },
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImageFromCamera() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  void _showConfirmDialog({
    required String title,
    required String message,
    required Color color,
    required String cancelText,
    required String confirmText,
    required VoidCallback onConfirm,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(cancelText),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: color),
            onPressed: onConfirm,
            child: Text(confirmText, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeProvider = context.watch<ThemeProvider>();
    final langProvider = context.watch<LanguageProvider>();
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          '',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            icon: Icon(Icons.settings_rounded, color: theme.colorScheme.primary),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _buildProfileSection(theme, authProvider),
            const SizedBox(height: 20),
            _buildTipBox(theme),
            const SizedBox(height: 20),

            _buildNotificationsCard(theme),
            const SizedBox(height: 20),
            _buildFavoritesSection(theme),
            const SizedBox(height: 20),
            _buildAccountInfo(theme, authProvider),
            const SizedBox(height: 25),
            _buildHelpSupportCard(theme),
            const SizedBox(height: 25),
            _buildActionButtons(theme, langProvider, authProvider),
          ],
        ),
      ),
    );
  }

  /*
   * User Identity Overview Builder.
   * Compiles dynamic local file references or fallback icons inside a layered ClipOval
   * stack structure to showcase specific user profile schemas.
   */
  Widget _buildProfileSection(ThemeData theme, AuthProvider authProvider) {
    return Column(
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: 55,
              backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.1),
              backgroundImage: _profileImage != null ? FileImage(_profileImage!) : null,
              child: _profileImage == null
                  ? Icon(Icons.person_rounded, size: 55, color: theme.colorScheme.primary)
                  : null,
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                onTap: _showImageSourceDialog,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2D6A4F),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                  ),
                  child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          authProvider.currentUser?.name ?? 'User Name',
          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          authProvider.currentUser?.email ?? 'user@example.com',
          style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
        ),
      ],
    );
  }

  /*
   * Inline Informational Banner Constructor.
   * Isolates botanical cultivation advice segments inside styled borders mapped against
   * localized layout brightness metrics.
   */
  Widget _buildTipBox(ThemeData theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.15)),
      ),
      child: Text(
        _currentTip,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.w600,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  /*
   * Channel Permission Preference Card.
   * Renders independent toggle triggers tied to hardware push notification services
   * and background scheduler loops.
   */
  Widget _buildNotificationsCard(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Notifications',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            title: const Text('Enable Notifications', style: TextStyle(fontWeight: FontWeight.w500)),
            subtitle: const Text('Receive plant care reminders'),
            secondary: Icon(Icons.notifications, color: theme.colorScheme.primary),
            activeColor: theme.colorScheme.primary,
            value: _notificationsEnabled,
            onChanged: (value) {
              setState(() {
                _notificationsEnabled = value;
              });
            },
          ),
          SwitchListTile(
            title: const Text('Watering Reminders', style: TextStyle(fontWeight: FontWeight.w500)),
            subtitle: const Text('Get notified when to water your plants'),
            secondary: Icon(Icons.water_drop, color: theme.colorScheme.primary),
            activeColor: theme.colorScheme.primary,
            value: _wateringRemindersEnabled,
            onChanged: (value) {
              setState(() {
                _wateringRemindersEnabled = value;
              });
            },
          ),
        ],
      ),
    );
  }

  /*
   * Structural Horizontal Asset Collection List.
   * Feeds verified image network streams along explicit viewport constraints, exposing
   * deep-link route gateways via linear scrolling containers.
   */
  Widget _buildFavoritesSection(ThemeData theme) {
    final List<String> favoritePlantImages = [
      'https://images.unsplash.com/photo-1614594975525-e45190c55d0b?q=80&w=100',
      'https://images.unsplash.com/photo-1596547609652-9cf5d8d76921?q=80&w=100',
      'https://i.pinimg.com/736x/b8/8f/e8/b88fe89b67149a660e20b94f2d9b485f.jpg',
      'https://i.pinimg.com/736x/a7/b2/d6/a7b2d60d26252e2c6c2f64b2c320cba9.jpg',
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'My Plants',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/my-plants');
                },
                child: const Text('View All', style: TextStyle(color: Color(0xFF2D6A4F), fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: favoritePlantImages.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Plant ${index + 1} details - Coming Soon'), duration: const Duration(seconds: 1)),
                    );
                  },
                  child: Container(
                    width: 80,
                    margin: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: NetworkImage(favoritePlantImages[index]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /*
   * Read-Only Data Grid Constructor.
   * Maps current active authenticated session properties down fixed row matrices,
   * masking protected values behind static text layouts.
   */
  Widget _buildAccountInfo(ThemeData theme, AuthProvider authProvider) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        children: [
          _infoRow(Icons.badge_outlined, 'Name', authProvider.currentUser?.name ?? 'Not set', theme),
          const Divider(height: 1),
          _infoRow(Icons.email_outlined, 'Email', authProvider.currentUser?.email ?? 'Not set', theme),
          const Divider(height: 1),
          ListTile(
            leading: Icon(Icons.lock_outline_rounded, color: theme.colorScheme.primary.withValues(alpha: 0.7)),
            title: const Text('Password', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            trailing: Text('••••••••', style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey.shade600)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
    );
  }

  /*
   * Explicit Metadata Presenter Tile.
   * Renders separate iconography alongside trailing string tokens to guarantee structural data alignment.
   */
  Widget _infoRow(IconData icon, String title, String value, ThemeData theme) {
    return ListTile(
      leading: Icon(icon, color: theme.colorScheme.primary.withValues(alpha: 0.7)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
      trailing: Text(value, style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey.shade600)),
    );
  }

  /*
   * External Resource Reference Aggregator.
   * Organizes app policy indices and remote contact channels within modular tile groups
   * to provide clean support portals.
   */
  Widget _buildHelpSupportCard(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Help & Support',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ListTile(
            leading: Icon(Icons.help_outline, color: theme.colorScheme.primary),
            title: const Text('FAQ', style: TextStyle(fontWeight: FontWeight.w500)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.pushNamed(context, '/faq');
            },
          ),
          ListTile(
            leading: Icon(Icons.support_agent, color: theme.colorScheme.primary),
            title: const Text('Contact Support', style: TextStyle(fontWeight: FontWeight.w500)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              _showContactSupportDialog(theme);
            },
          ),
          ListTile(
            leading: Icon(Icons.privacy_tip_outlined, color: theme.colorScheme.primary),
            title: const Text('Privacy Policy', style: TextStyle(fontWeight: FontWeight.w500)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.pushNamed(context, '/privacy-policy');
            },
          ),
        ],
      ),
    );
  }

  /*
   * Modal Contact Portal Trigger.
   * Mounts communication shortcuts onto dynamic overlay trees, exposing explicit
   * support endpoints for instant user inquiries.
   */
  void _showContactSupportDialog(ThemeData theme) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.support_agent, color: theme.colorScheme.primary),
            const SizedBox(width: 10),
            const Text('Contact Support', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('How would you like to contact us?', style: TextStyle(fontSize: 14)),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.email, color: Color(0xFF2D6A4F)),
              title: const Text('Email Us', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('support@greendr.com'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Opening email...')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.chat_bubble_outline, color: Color(0xFF2D6A4F)),
              title: const Text('Live Chat', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('Available 24/7'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Live Chat - Coming Soon')),
                );
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  /*
   * Session Termination Controller Section.
   * Compiles high-contrast warning elements to process identity mutations
   * or wipe explicit remote credentials securely.
   */
  Widget _buildActionButtons(ThemeData theme, LanguageProvider langProvider, AuthProvider authProvider) {
    return Column(
      children: [
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
            side: BorderSide(color: theme.colorScheme.error),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          onPressed: () => _showConfirmDialog(
            title: langProvider.translate('logout'),
            message: langProvider.translate('logoutMsg'),
            color: theme.colorScheme.error,
            cancelText: langProvider.translate('cancel'),
            confirmText: langProvider.translate('confirm'),
            onConfirm: () {
              authProvider.logout();
              Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
            },
          ),
          icon: Icon(Icons.logout_rounded, color: theme.colorScheme.error, size: 18),
          label: Text(
            langProvider.translate('logout'),
            style: TextStyle(fontWeight: FontWeight.bold, color: theme.colorScheme.error),
          ),
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: () => _showConfirmDialog(
            title: langProvider.translate('deleteAccount'),
            message: langProvider.translate('deleteMsg'),
            color: theme.colorScheme.error,
            cancelText: langProvider.translate('cancel'),
            confirmText: langProvider.translate('confirm'),
            onConfirm: () {
              authProvider.logout();
              Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
            },
          ),
          child: Text(
            langProvider.translate('deleteAccount'),
            style: TextStyle(color: theme.colorScheme.error, fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}