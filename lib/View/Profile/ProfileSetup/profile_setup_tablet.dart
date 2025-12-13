import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:bright_weddings/Component/Forms/info_form_one.dart';
import 'package:bright_weddings/Component/Forms/info_form_two.dart';
import 'package:bright_weddings/Controller/new_registration_controller.dart';
import 'package:bright_weddings/View/Dashboard/dashboard_mob.dart';

/// Tablet layout for Profile Setup Page.
/// Optimized for tablet screen sizes (600px - 1000px).
class ProfileSetupTablet extends StatelessWidget {
  ProfileSetupTablet({super.key});

  final NewRegistrationController controller =
      Get.find<NewRegistrationController>();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            // Custom Header with Progress
            _buildHeader(context, isDark, screenWidth),
            
            // Progress Indicator
            _buildProgressIndicator(isDark),
            
            // Form Content
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 20,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Obx(() {
                        return AnimatedSwitcher(
                          duration: const Duration(milliseconds: 400),
                          transitionBuilder: (child, animation) => FadeTransition(
                            opacity: animation,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0.1, 0),
                                end: Offset.zero,
                              ).animate(CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeOutCubic,
                              )),
                              child: child,
                            ),
                          ),
                          child: controller.currentFormIndex.value == 0
                              ? InfoFormOne(
                                  key: const ValueKey('form1'),
                                  onNext: () {
                                    controller.currentFormIndex.value = 1;
                                  },
                                )
                              : InfoFormTwo(
                                  key: const ValueKey('form2'),
                                  onBack: () {
                                    controller.currentFormIndex.value = 0;
                                  },
                                  onNext: () => _saveAndNavigate(),
                                ),
                        );
                      }),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isDark, double screenWidth) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [const Color(0xFF1E1E1E), const Color(0xFF2D2D2D)]
              : [const Color(0xFFFFF8E7), const Color(0xFFFFF0D6)],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Profile Icon with gradient background
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFE91E63), Color(0xFFFF6B6B)],
              ),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFE91E63).withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(Icons.person_outline, color: Colors.white, size: 32),
          ),
          const SizedBox(width: 20),
          // Title and subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Complete Your Profile",
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : const Color(0xFF8B4513),
                  ),
                ),
                const SizedBox(height: 4),
                Obx(() => Text(
                  controller.currentFormIndex.value == 0
                      ? "Step 1 of 2 - Basic Information"
                      : "Step 2 of 2 - Additional Details",
                  style: GoogleFonts.lato(
                    fontSize: 15,
                    color: isDark ? Colors.grey[400] : const Color(0xFF8B4513).withOpacity(0.7),
                  ),
                )),
              ],
            ),
          ),
          // Skip button with icon
          TextButton.icon(
            onPressed: () => _showSkipDialog(context, isDark),
            icon: Icon(
              Icons.skip_next,
              size: 20,
              color: isDark ? Colors.grey[400] : Colors.grey[600],
            ),
            label: Text(
              "Skip for now",
              style: GoogleFonts.lato(
                color: isDark ? Colors.grey[400] : Colors.grey[600],
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              backgroundColor: isDark ? Colors.grey[800] : Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
      child: Obx(() {
        final progress = controller.currentFormIndex.value == 0 ? 0.5 : 1.0;
        return Column(
          children: [
            // Step indicators
            Row(
              children: [
                _buildStepIndicator(1, "Basic Info", controller.currentFormIndex.value >= 0, isDark),
                Expanded(
                  child: Container(
                    height: 4,
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: controller.currentFormIndex.value >= 1
                          ? const Color(0xFFE91E63)
                          : (isDark ? Colors.grey[700] : Colors.grey[300]),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                _buildStepIndicator(2, "Details", controller.currentFormIndex.value >= 1, isDark),
              ],
            ),
            const SizedBox(height: 16),
            // Linear progress bar
            LinearPercentIndicator(
              lineHeight: 8.0,
              percent: progress,
              backgroundColor: isDark ? Colors.grey[800] : Colors.grey[200],
              progressColor: const Color(0xFFE91E63),
              barRadius: const Radius.circular(10),
              animation: true,
              animationDuration: 400,
            ),
          ],
        );
      }),
    );
  }

  Widget _buildStepIndicator(int step, String label, bool isActive, bool isDark) {
    return Column(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFFE91E63) : (isDark ? Colors.grey[800] : Colors.grey[300]),
            shape: BoxShape.circle,
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: const Color(0xFFE91E63).withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: isActive
                ? const Icon(Icons.check, color: Colors.white, size: 22)
                : Text(
                    step.toString(),
                    style: GoogleFonts.poppins(
                      color: isDark ? Colors.grey[500] : Colors.grey[600],
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: GoogleFonts.lato(
            fontSize: 13,
            color: isActive
                ? (isDark ? Colors.white : const Color(0xFF8B4513))
                : (isDark ? Colors.grey[500] : Colors.grey[600]),
            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  void _showSkipDialog(BuildContext context, bool isDark) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 28),
              ),
              const SizedBox(width: 14),
              Text(
                "Skip Profile Setup?",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
          content: Text(
            "You can complete your profile later from the settings. However, a complete profile helps you find better matches!",
            style: GoogleFonts.lato(
              fontSize: 15,
              color: isDark ? Colors.grey[400] : Colors.grey[700],
              height: 1.5,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Continue Setup",
                style: GoogleFonts.lato(
                  color: const Color(0xFFE91E63),
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _navigateToDashboard();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[600],
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(
                "Skip for Now",
                style: GoogleFonts.lato(color: Colors.white, fontSize: 15),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _saveAndNavigate() async {
    final success = await controller.saveProfileToFirestore();
    
    if (success) {
      _navigateToDashboard();
    }
  }

  void _navigateToDashboard() {
    Get.offAll(() => DashboardMob());
  }
}
