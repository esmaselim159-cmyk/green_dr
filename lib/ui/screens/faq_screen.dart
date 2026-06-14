import 'package:flutter/material.dart';

class FAQScreen extends StatelessWidget {
  const FAQScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final List<Map<String, String>> faqs = [
      {
        'q': 'How often should I water my plants?',
        'a': 'It depends on the plant type, soil moisture, and season. Generally, most indoor plants prefer being watered every 7-14 days. Always check the top inch of soil before watering.'
      },
      {
        'q': 'Why are my plant leaves turning yellow?',
        'a': 'Yellow leaves are most commonly caused by overwatering or poor drainage, which leads to root rot. Other factors include lack of sunlight, nutrient deficiency, or natural aging.'
      },
      {
        'q': 'How much light do indoor plants need?',
        'a': 'Most indoor plants thrive in bright, indirect sunlight for about 6-8 hours a day. Direct sunlight can scorch their leaves, while too little light will stunt their growth.'
      },
      {
        'q': 'How does the AI diagnosis feature work?',
        'a': 'Simply take a clear photo of your plant\'s affected leaf or upload it from your gallery. Our AI model will analyze the patterns to identify potential diseases and suggest treatments.'
      },
      {
        'q': 'Can I save my diagnosed plants to a collection?',
        'a': 'Yes! You can add your plants to the "My Plants" section to track their growth, keep a history of their health diagnoses, and set personalized care reminders.'
      },
      {
        'q': 'Is my personal profile data secure?',
        'a': 'Absolutely. Your personal account data and login credentials are encrypted and stored securely using local SQLite databases and standard secure authentication protocols.'
      },
      {
        'q': 'What does the "Confidence Score" in the analysis mean?',
        'a': 'After an AI analysis, we provide a Confidence Score (e.g., 94% certain). This percentage indicates how sure the AI model is about its diagnosis. Scores above 90% are very reliable, but lower scores may suggest the symptoms are subtle or complex.'
      },
      {
        'q': 'How does selecting "Observed Symptoms" improve the diagnosis?',
        'a': 'By selecting symptoms you manually notice on your plant—like "Brown Spots," "Wilted," or "Yellow Leaves" from our curated list—you give the AI context. The AI uses this additional information to refine its image-based analysis, significantly increasing the precision and confidence of the final diagnosis.'
      },
      {
        'q': 'How often should I really water my indoor plants?',
        'a': 'It depends on the plant type, soil type, pot drainage, and environmental season. Generally, it’s best to water most indoor plants every 7-14 days. Always test the top inch of soil; if it is dry, it is likely time to water.'
      },
      {
        'q': 'Why are my plant\'s leaves turning yellow, and what does it mean?',
        'a': 'Yellow leaves, or "Chlorosis," are most commonly a result of overwatering or poor drainage, leading to root rot. Other factors include nutrient deficiencies (like nitrogen or magnesium), natural aging of the plant, or a lack of sufficient sunlight.'
      },
      {
        'q': 'Does the quality of my water really affect my plants?',
        'a': 'Yes, significantly. Tap water can contain chlorine and minerals that build up over time. Distilled water or collected rainwater is better, especially for sensitive species. Using filtered or properly prepared water is essential for advanced plant care.'
      },
      {
        'q': 'What is "Plant Communication," and can my plants tell each other they are sick?',
        'a': 'Scientific studies suggest that plants can communicate. Through volatile organic compounds (VOCs) released into the air and fungi networks in the soil (like the "Wood Wide Web"), healthy plants can sometimes detect when neighboring plants are stressed or under attack from pests, potentially activating their own defense mechanisms in response.'
      },
      {
        'q': 'Can I track my plant\'s growth with GreenDr?',
        'a': 'Absolutely! You can add your plants to the "My Plants" section to track their health history, set personalized care reminders, and monitor their growth over time with each new analysis.'
      },
    ];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'FAQ',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        itemCount: faqs.length,
        separatorBuilder: (context, index) => const SizedBox(height: 14),
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Theme(
              data: theme.copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                iconColor: theme.colorScheme.primary,
                collapsedIconColor: Colors.grey,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                collapsedShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.help_outline_rounded,
                    color: theme.colorScheme.primary,
                    size: 20,
                  ),
                ),
                title: Text(
                  faqs[index]['q']!,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    height: 1.3,
                  ),
                ),
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16, top: 4),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.02),
                      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                      child: Text(
                        faqs[index]['a']!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.grey.shade700,
                          height: 1.5,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}