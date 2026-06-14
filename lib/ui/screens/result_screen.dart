import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../logic/provider/plant_provider.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen>
    with TickerProviderStateMixin {

  /*
   * Staggered Animation Array Storage.
   * Manages independent AnimationController contexts and curves inside parallel lists
   * to decouple isolated linear execution times.
   */
  final List<AnimationController> _controllers = [];
  final List<Animation<double>> _fades = [];
  final List<Animation<Offset>> _slides = [];

  static const int _itemCount = 7;

  @override
  void initState() {
    super.initState();
    /*
     * Loop-Driven Microtask Scheduler.
     * Generates custom mathematical delay triggers using explicit loop index scalar keys
     * to orchestrate sequential visual entrance workflows.
     */
    for (int i = 0; i < _itemCount; i++) {
      final ctrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 450),
      );
      _controllers.add(ctrl);
      _fades.add(CurvedAnimation(parent: ctrl, curve: Curves.easeOut));
      _slides.add(
        Tween<Offset>(begin: const Offset(0, 0.25), end: Offset.zero)
            .animate(CurvedAnimation(parent: ctrl, curve: Curves.easeOut)),
      );
      Future.delayed(Duration(milliseconds: 80 + i * 120), () {
        if (mounted) ctrl.forward();
      });
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) c.dispose();
    super.dispose();
  }

  /*
   * Multi-Transition Aggregator Widget.
   * Encapsulates composite visual effects by chaining structural alpha-fades alongside
   * coordinate-offset vector slide layers.
   */
  Widget _animated(int index, Widget child) {
    return FadeTransition(
      opacity: _fades[index],
      child: SlideTransition(position: _slides[index], child: child),
    );
  }

  /*
   * Dynamic Type Parsing Utility.
   * Normalizes incoming raw untyped payload schemas from remote server hooks into safe,
   * line-broken string lists or structured fallbacks.
   */
  String _parseApiField(dynamic field, String fallback) {
    if (field == null) return fallback;
    if (field is String) return field;
    if (field is List) {
      if (field.isEmpty) return fallback;
      return field.map((e) => "• $e").join('\n');
    }
    return field.toString();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final plantProvider = Provider.of<PlantProvider>(context);

    // Condition A: Asynchronous Background Thread Execution State
    if (plantProvider.isLoading) {
      return Scaffold(
        backgroundColor: const Color(0xFFF5F9F5),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(
                color: const Color(0xFF3B6D11),
                strokeWidth: 3,
              ),
              const SizedBox(height: 20),
              Text(
                "Analyzing your plant...",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Condition B: Boundary Exceptions / Failed Transaction Fallback
    if (plantProvider.diagnosisResult == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text(''),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.black87,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              elevation: 0,
              color: Colors.red.shade50,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline,
                        size: 48, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(
                      plantProvider.errorMessage ??
                          "No diagnosis data available.",
                      textAlign: TextAlign.center,
                      style:
                      const TextStyle(color: Colors.red, fontSize: 14),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      icon: const Icon(Icons.replay),
                      label: const Text("Try Again"),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    // Context Extraction Block processing upstream serialized response maps
    final bool isHealthy    = plantProvider.isHealthy;
    final double confidence = plantProvider.healthProbability;
    final disease           = plantProvider.topDisease;
    final details           = disease?['details'] as Map<String, dynamic>?;

    final String diseaseName = disease?['name'] ?? "No disease detected";

    final String description = _parseApiField(
      details?['description'],
      isHealthy
          ? "Your plant appears to be in good health."
          : "No description available.",
    );

    final rawTreatment = details?['treatment'];
    String treatment =
    isHealthy ? "No specific treatment needed." : "Consult a specialist.";
    String prevention = "Maintain regular care.";

    if (rawTreatment is Map) {
      final chemical   = rawTreatment['chemical'];
      final biological = rawTreatment['biological'];
      if (chemical != null) {
        treatment = _parseApiField(chemical, treatment);
      } else if (biological != null) {
        treatment = _parseApiField(biological, treatment);
      }
      if (rawTreatment['prevention'] != null) {
        prevention = _parseApiField(rawTreatment['prevention'], prevention);
      }
    } else if (rawTreatment != null) {
      treatment = _parseApiField(rawTreatment, treatment);
    }

    final rawClassification = details?['classification'];
    final bool isDangerous  = rawClassification != null &&
        rawClassification.toString().toLowerCase().contains('dangerous');

    const Color greenDark   = Color(0xFF27500A);
    const Color greenMid    = Color(0xFF3B6D11);
    const Color greenLight  = Color(0xFFEAF3DE);
    const Color greenBorder = Color(0xFFC0DD97);

    final Color heroBg = isHealthy ? greenLight : const Color(0xFFFFEBEE);
    final Color heroBorder =
    isHealthy ? greenBorder : const Color(0xFFFFCDD2);
    final Color heroIconBg =
    isHealthy ? greenBorder : const Color(0xFFFFCDD2);
    final Color heroIconColor  = isHealthy ? greenDark : const Color(0xFFC62828);
    final Color heroTitleColor = isHealthy ? greenDark : const Color(0xFFB71C1C);
    final Color heroSubColor   = isHealthy ? greenMid  : const Color(0xFFC62828);
    final Color badgeBg        = isHealthy ? greenBorder : const Color(0xFFFFCDD2);
    final Color badgeText      = isHealthy ? greenDark : const Color(0xFFB71C1C);

    // Condition C: Active Visual Payload Presenter
    return Scaffold(
      backgroundColor: const Color(0xFFF5F9F5),
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.eco_rounded, color: Color(0xFF3B6D11), size: 20),
            SizedBox(width: 8),
            Text(
              'Green Dr Analysis',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 17,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        surfaceTintColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /*
             * Overview Hero Header Card.
             * Displays dynamic categorical diagnosis labels alongside localized percentage metrics.
             */
            _animated(
              0,
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: heroBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: heroBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: heroIconBg,
                          child: Icon(
                            isHealthy
                                ? Icons.check_circle_outline_rounded
                                : Icons.warning_amber_rounded,
                            color: heroIconColor,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isHealthy ? 'Healthy Plant' : 'Issue Detected',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: heroTitleColor,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              "Confidence: ${confidence.toStringAsFixed(1)}%",
                              style: TextStyle(
                                  fontSize: 13, color: heroSubColor),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: badgeBg,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isHealthy
                                ? Icons.eco_outlined
                                : Icons.bug_report_outlined,
                            size: 14,
                            color: badgeText,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            isHealthy ? 'No issues found' : diseaseName,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: badgeText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            _animated(
              1,
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 10),
                child: Text(
                  isHealthy ? 'PLANT CARE' : 'DIAGNOSIS',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: greenMid,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),

            /*
             * Conditional Information Card Router.
             * Forks compilation loops to push either pathological data or protective agricultural advice.
             */
            if (!isHealthy) ...[
              _animated(2, _buildCard(
                icon: Icons.biotech,
                title: 'Description',
                content: description,
                iconColor: greenMid,
              )),
              _animated(3, _buildCard(
                icon: Icons.medical_services_outlined,
                title: 'Treatment Plan',
                content: treatment,
                iconColor: greenMid,
              )),
              _animated(4, _buildCard(
                icon: Icons.shield_outlined,
                title: 'Prevention Tips',
                content: prevention,
                iconColor: greenMid,
              )),
              _animated(5, _buildCard(
                icon: Icons.speed_outlined,
                title: 'Severity Level',
                content: isDangerous
                    ? 'High — Immediate intervention required'
                    : 'Low — Regular monitoring is enough',
                iconColor: isDangerous
                    ? Colors.red.shade700
                    : greenMid,
              )),
            ] else ...[
              _animated(2, _buildCard(
                icon: Icons.eco_outlined,
                title: 'Current Status',
                content: 'Your plant is clear of known diseases.',
                iconColor: greenMid,
              )),
              _animated(3, _buildCard(
                icon: Icons.lightbulb_outline_rounded,
                title: 'Plant Care Advice',
                content: description,
                iconColor: greenMid,
              )),
              _animated(4, _buildCard(
                icon: Icons.star_border_rounded,
                title: 'General Recommendation',
                content:
                'Keep a balanced watering schedule, provide adequate sunlight, and avoid over-fertilizing.',
                iconColor: greenMid,
              )),
            ],

            _animated(
              6,
              Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 8),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: greenDark,
                      foregroundColor: greenLight,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    icon: const Icon(Icons.refresh_rounded, size: 20),
                    label: const Text(
                      'Analyze Another Plant',
                      style: TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 15),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  /*
   * Isolated Data Tile Constructor.
   * Standardizes informational presentation surfaces by enforcing consistent padding intervals.
   */
  Widget _buildCard({
    required IconData icon,
    required String title,
    required String content,
    required Color iconColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE8F0E8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: iconColor),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1B3A0F),
                ),
              ),
            ],
          ),
          const Divider(height: 20, thickness: 0.5, color: Color(0xFFEEEEEE)),
          Text(
            content,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade700,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}