import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Privacy Policy',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /*
             * Informational Page Hero Header.
             * Displays centered structural brand iconography using custom transparency parameters
             * to anchor the secondary content tree view.
             */
            Center(
              child: Icon(
                Icons.privacy_tip_rounded,
                size: 80,
                color: theme.colorScheme.primary.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: 24),

            Text(
              'Green DR Privacy Policy',
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Last updated: June 2026',
              style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
            ),
            const Divider(height: 32),

            _buildSectionTitle(theme, '1. Information We Collect'),
            _buildSectionContent(
              theme,
              'We collect information to provide better services to all our users. This includes '
                  'the plant data you upload, diagnosis history, and profile details like your name '
                  'and email address when you create an account.',
            ),

            _buildSectionTitle(theme, '2. How We Use Information'),
            _buildSectionContent(
              theme,
              'The data we collect is used to analyze plant health, improve our dental/caries algorithms '
                  'where applicable, send you timely watering reminders, and customize your app experience.',
            ),

            _buildSectionTitle(theme, '3. Data Storage and Security'),
            _buildSectionContent(
              theme,
              'Your security is important to us. We use secure local databases (SQLite) and industry-standard '
                  'protocols to safeguard your personal login information and prevent unauthorized access.',
            ),

            _buildSectionTitle(theme, '4. Third-Party Services'),
            _buildSectionContent(
              theme,
              'Our app does not share your personal identification data or scanned plant results with '
                  'any third-party companies, except for core diagnostic APIs required to process leaf health data.',
            ),

            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 10),

            Center(
              child: Text(
                'If you have any questions, please contact support.',
                style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey.shade600),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  /*
   * Segment Subtitle Label Factory.
   * Standardizes category subtitle headings by appending specific primary color schemes
   * derived from localized global theme keys.
   */
  Widget _buildSectionTitle(ThemeData theme, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }

  /*
   * Structural Paragraph Layout Frame.
   * Wraps long prose description strings with standardized font height scalers
   * and neutral color profiles to maximize interface text legibility.
   */
  Widget _buildSectionContent(ThemeData theme, String content) {
    return Text(
      content,
      style: theme.textTheme.bodyMedium?.copyWith(
        height: 1.5,
        color: Colors.grey.shade700,
      ),
    );
  }
}