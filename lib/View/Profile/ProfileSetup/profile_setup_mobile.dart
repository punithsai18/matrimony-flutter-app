import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:bright_weddings/Component/Forms/info_form_one.dart';
import 'package:bright_weddings/Component/Forms/info_form_two.dart';
import 'package:bright_weddings/Controller/new_registration_controller.dart';
import 'package:bright_weddings/View/Dashboard/dashboard_mob.dart';

/// Mobile layout for Profile Setup Page.
/// Optimized for mobile screen sizes (< 600px).
class ProfileSetupMobile extends StatelessWidget {
  ProfileSetupMobile({super.key});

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
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isDark, double screenWidth) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth < 400 ? 12 : 16,
        vertical: 16,
      ),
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
            padding: EdgeInsets.all(screenWidth < 400 ? 10 : 12),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFE91E63), Color(0xFFFF6B6B)],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFE91E63).withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              Icons.person_outline,
              color: Colors.white,
              size: screenWidth < 400 ? 24 : 28,
            ),
          ),
          SizedBox(width: screenWidth < 400 ? 12 : 16),
          // Title and subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Complete Your Profile",
                  style: GoogleFonts.poppins(
                    fontSize: screenWidth < 400 ? 16 : 18,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : const Color(0xFF8B4513),
                  ),
                ),
                const SizedBox(height: 2),
                Obx(() => Text(
                  controller.currentFormIndex.value == 0
                      ? "Step 1 of 2 - Basic Info"
                      : "Step 2 of 2 - Details",
                  style: GoogleFonts.lato(
                    fontSize: screenWidth < 400 ? 11 : 13,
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
              size: 16,
              color: isDark ? Colors.grey[400] : Colors.grey[600],
            ),
            label: Text(
              "Skip",
              style: GoogleFonts.lato(
                color: isDark ? Colors.grey[400] : Colors.grey[600],
                fontSize: screenWidth < 400 ? 12 : 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            style: TextButton.styleFrom(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth < 400 ? 8 : 12,
                vertical: screenWidth < 400 ? 6 : 8,
              ),
              backgroundColor: isDark ? Colors.grey[800] : Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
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
                    height: 3,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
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
            const SizedBox(height: 12),
            // Linear progress bar
            LinearPercentIndicator(
              lineHeight: 6.0,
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
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFFE91E63) : (isDark ? Colors.grey[800] : Colors.grey[300]),
            shape: BoxShape.circle,
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: const Color(0xFFE91E63).withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: isActive
                ? const Icon(Icons.check, color: Colors.white, size: 18)
                : Text(
                    step.toString(),
                    style: GoogleFonts.poppins(
                      color: isDark ? Colors.grey[500] : Colors.grey[600],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.lato(
            fontSize: 11,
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
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 24),
              ),
              const SizedBox(width: 12),
              Text(
                "Skip Profile Setup?",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
          content: Text(
            "You can complete your profile later from the settings. However, a complete profile helps you find better matches!",
            style: GoogleFonts.lato(
              fontSize: 14,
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
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: Text(
                "Skip for Now",
                style: GoogleFonts.lato(color: Colors.white),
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
