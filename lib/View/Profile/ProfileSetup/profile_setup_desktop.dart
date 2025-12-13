import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:bright_weddings/Component/Forms/info_form_one.dart';
import 'package:bright_weddings/Component/Forms/info_form_two.dart';
import 'package:bright_weddings/Controller/new_registration_controller.dart';
import 'package:bright_weddings/View/Dashboard/dashboard_mob.dart';

/// Desktop/Laptop layout for Profile Setup Page.
/// Features a two-column layout with progress on the left and form on the right.
class ProfileSetupDesktop extends StatelessWidget {
  ProfileSetupDesktop({super.key});

  final NewRegistrationController controller =
      Get.find<NewRegistrationController>();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF0A0A0A) : const Color(0xFFF8F9FA),
      body: SafeArea(
        child: Row(
          children: [
            // Left Side Panel - Progress & Info with enhanced design
            Container(
              width: screenWidth * 0.38,
              constraints: const BoxConstraints(maxWidth: 500),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: isDark
                      ? [
                          const Color(0xFF1A1A2E),
                          const Color(0xFF16213E),
                          const Color(0xFF0F3460),
                        ]
                      : [
                          const Color(0xFFFFF8F0),
                          const Color(0xFFFFF4E6),
                          const Color(0xFFFFE8D6),
                        ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: isDark
                        ? Colors.black.withOpacity(0.3)
                        : Colors.black.withOpacity(0.08),
                    blurRadius: 30,
                    offset: const Offset(4, 0),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Logo/Brand Section with enhanced styling
                  _buildBrandSection(isDark, screenHeight),

                  // Progress Section
                  Expanded(
                    child: _buildProgressSection(isDark),
                  ),

                  // Decorative element
                  //_buildDecorativePattern(isDark),

                  //_buildBottomInfo(isDark),

                  // Bottom Info
                ],
              ),
            ),

            // Right Side - Form Content with modern card design
            Expanded(
              child: Container(
                color:
                    isDark ? const Color(0xFF0A0A0A) : const Color(0xFFF8F9FA),
                child: Column(
                  children: [
                    // Header with Skip Button
                    _buildFormHeader(context, isDark),

                    // Form Content with card container
                    Expanded(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 750),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 32, vertical: 16),
                            child: Container(
                              decoration: BoxDecoration(
                                color: isDark
                                    ? const Color(0xFF1A1A1A)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(28),
                                border: Border.all(
                                  color: isDark
                                      ? Colors.white.withOpacity(0.05)
                                      : Colors.grey.withOpacity(0.1),
                                  width: 1,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: isDark
                                        ? Colors.black.withOpacity(0.4)
                                        : Colors.black.withOpacity(0.06),
                                    blurRadius: 30,
                                    offset: const Offset(0, 8),
                                  ),
                                  BoxShadow(
                                    color: isDark
                                        ? Colors.black.withOpacity(0.2)
                                        : Colors.black.withOpacity(0.03),
                                    blurRadius: 10,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Obx(() {
                                return AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 500),
                                  transitionBuilder: (child, animation) {
                                    return FadeTransition(
                                      opacity: animation,
                                      child: SlideTransition(
                                        position: Tween<Offset>(
                                          begin: const Offset(0.05, 0),
                                          end: Offset.zero,
                                        ).animate(CurvedAnimation(
                                          parent: animation,
                                          curve: Curves.easeOutCubic,
                                        )),
                                        child: child,
                                      ),
                                    );
                                  },
                                  child: controller.currentFormIndex.value == 0
                                      ? InfoFormOne(
                                          key: const ValueKey('form1'),
                                          onNext: () {
                                            controller.currentFormIndex.value =
                                                1;
                                          },
                                        )
                                      : InfoFormTwo(
                                          key: const ValueKey('form2'),
                                          onBack: () {
                                            controller.currentFormIndex.value =
                                                0;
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBrandSection(bool isDark, double screenHeight) {
    return Container(
      padding: const EdgeInsets.fromLTRB(40, 40, 40, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo with enhanced gradient and glow
          Container(
            padding: const EdgeInsets.all(20),
            child: Image.asset(
              "assets/images/vector_wedding.png",
              width: 80,
              height: 80,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 11),
          // Title with better typography
          Text(
            "Bright Weddings,..",
            style: GoogleFonts.playfairDisplay(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : const Color(0xFF2C1810),
              letterSpacing: -0.5,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 12),
          // Subtitle with better styling
          Text(
            "Complete your profile to find your perfect match",
            style: GoogleFonts.lato(
              fontSize: 16,
              color: isDark
                  ? Colors.grey[400]
                  : const Color(0xFF8B4513).withOpacity(0.8),
              height: 1.6,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 24),
          // Decorative divider
          Container(
            height: 3,
            width: 80,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFE91E63), Color(0xFFFF6B6B)],
              ),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressSection(bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Obx(() {
        final currentStep = controller.currentFormIndex.value;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section header with icon
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withOpacity(0.1)
                        : const Color(0xFFE91E63).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.timeline_rounded,
                    size: 20,
                    color: isDark ? Colors.white70 : const Color(0xFFE91E63),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  "Your Progress",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : const Color(0xFF2C1810),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Step 1 with enhanced styling
            _buildProgressStep(
              step: 1,
              title: "Basic Information",
              description: "Name, birthdate, caste details",
              isActive: currentStep >= 0,
              isCompleted: currentStep >= 1,
              isDark: isDark,
            ),

            // Animated connecting line
            Container(
              margin: const EdgeInsets.only(left: 22),
              height: 50,
              width: 3,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: currentStep >= 1
                      ? [
                          const Color(0xFFE91E63),
                          const Color(0xFFFF6B6B),
                        ]
                      : [
                          isDark ? Colors.grey[700]! : Colors.grey[300]!,
                          isDark ? Colors.grey[800]! : Colors.grey[200]!,
                        ],
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Step 2 with enhanced styling
            _buildProgressStep(
              step: 2,
              title: "Additional Details",
              description: "Contact, education, preferences",
              isActive: currentStep >= 1,
              isCompleted: false,
              isDark: isDark,
            ),

            const SizedBox(height: 24),

            // Tips section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withOpacity(0.05)
                    : Colors.white.withOpacity(0.6),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDark
                      ? Colors.white.withOpacity(0.1)
                      : Colors.white.withOpacity(0.8),
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.lightbulb_outline_rounded,
                    color: isDark ? Colors.amber[300] : Colors.amber[700],
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "A complete profile increases your chances of finding the perfect match!",
                      style: GoogleFonts.lato(
                        fontSize: 13,
                        color:
                            isDark ? Colors.grey[300] : const Color(0xFF2C1810),
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // Enhanced progress percentage card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: isDark
                      ? [
                          const Color(0xFF2D2D2D),
                          const Color(0xFF1E1E1E),
                        ]
                      : [
                          Colors.white,
                          const Color(0xFFFFF8F0),
                        ],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isDark
                      ? Colors.white.withOpacity(0.1)
                      : Colors.grey.withOpacity(0.2),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: isDark
                        ? Colors.black.withOpacity(0.3)
                        : Colors.black.withOpacity(0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  CircularPercentIndicator(
                    radius: 40,
                    lineWidth: 7,
                    percent: currentStep == 0 ? 0.5 : 1.0,
                    center: Text(
                      "${currentStep == 0 ? 50 : 100}%",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFE91E63),
                      ),
                    ),
                    progressColor: const Color(0xFFE91E63),
                    backgroundColor:
                        isDark ? Colors.grey[800]! : Colors.grey[200]!,
                    animation: true,
                    animationDuration: 600,
                    circularStrokeCap: CircularStrokeCap.round,
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Profile Completion",
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color:
                                isDark ? Colors.white : const Color(0xFF2C1810),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Step ${currentStep + 1} of 2",
                          style: GoogleFonts.lato(
                            fontSize: 13,
                            color: isDark ? Colors.grey[400] : Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildProgressStep({
    required int step,
    required String title,
    required String description,
    required bool isActive,
    required bool isCompleted,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isActive
            ? (isDark
                ? Colors.white.withOpacity(0.05)
                : Colors.white.withOpacity(0.6))
            : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isActive
              ? (isDark
                  ? const Color(0xFFE91E63).withOpacity(0.3)
                  : const Color(0xFFE91E63).withOpacity(0.2))
              : Colors.transparent,
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          // Step Number/Check with enhanced design
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: isActive
                  ? const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFE91E63), Color(0xFFFF6B6B)],
                    )
                  : null,
              color: !isActive
                  ? (isDark ? Colors.grey[800] : Colors.grey[300])
                  : null,
              shape: BoxShape.circle,
              boxShadow: isActive
                  ? [
                      BoxShadow(
                        color: const Color(0xFFE91E63).withOpacity(0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ]
                  : [],
            ),
            child: Center(
              child: isCompleted
                  ? const Icon(
                      Icons.check_rounded,
                      color: Colors.white,
                      size: 24,
                    )
                  : Text(
                      step.toString(),
                      style: GoogleFonts.poppins(
                        color: isActive
                            ? Colors.white
                            : (isDark ? Colors.grey[500] : Colors.grey[600]),
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
            ),
          ),
          const SizedBox(width: 16),
          // Step Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isActive
                        ? (isDark ? Colors.white : const Color(0xFF2C1810))
                        : (isDark ? Colors.grey[500] : Colors.grey[600]),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: GoogleFonts.lato(
                    fontSize: 13,
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDecorativePattern(bool isDark) {
    return Container(
      height: 80,
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: isDark
              ? [
                  Colors.white.withOpacity(0.02),
                  Colors.white.withOpacity(0.05),
                  Colors.white.withOpacity(0.02),
                ]
              : [
                  const Color(0xFFE91E63).withOpacity(0.05),
                  const Color(0xFFFF6B6B).withOpacity(0.08),
                  const Color(0xFFE91E63).withOpacity(0.05),
                ],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          Positioned(
            left: -20,
            top: -20,
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDark
                    ? Colors.white.withOpacity(0.03)
                    : const Color(0xFFE91E63).withOpacity(0.1),
              ),
            ),
          ),
          Positioned(
            right: 10,
            bottom: -10,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDark
                    ? Colors.white.withOpacity(0.03)
                    : const Color(0xFFFF6B6B).withOpacity(0.1),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomInfo(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: isDark
                ? Colors.white.withOpacity(0.08)
                : Colors.black.withOpacity(0.08),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.green.withOpacity(0.15)
                  : Colors.green.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.verified_user_rounded,
              color: isDark ? Colors.green[300] : Colors.green[700],
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              "Your information is secure and will be used only for matchmaking purposes.",
              style: GoogleFonts.lato(
                fontSize: 13,
                color: isDark
                    ? Colors.grey[400]
                    : const Color(0xFF2C1810).withOpacity(0.7),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormHeader(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 28),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isDark
                ? Colors.white.withOpacity(0.05)
                : Colors.black.withOpacity(0.05),
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(() => Text(
                      controller.currentFormIndex.value == 0
                          ? "Basic Information"
                          : "Additional Details",
                      style: GoogleFonts.poppins(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : const Color(0xFF2C1810),
                        letterSpacing: -0.5,
                      ),
                    )),
                const SizedBox(height: 6),
                Obx(() => Text(
                      controller.currentFormIndex.value == 0
                          ? "Let's get started with your basic details"
                          : "Tell us more about yourself",
                      style: GoogleFonts.lato(
                        fontSize: 15,
                        color: isDark ? Colors.grey[400] : Colors.grey[600],
                      ),
                    )),
              ],
            ),
          ),
          const SizedBox(width: 20),
          // Enhanced skip button
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: isDark
                      ? Colors.black.withOpacity(0.2)
                      : Colors.black.withOpacity(0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextButton.icon(
              onPressed: () => _showSkipDialog(context, isDark),
              icon: Icon(
                Icons.skip_next_rounded,
                size: 20,
                color: isDark ? Colors.grey[400] : Colors.grey[600],
              ),
              label: Text(
                "Skip for now",
                style: GoogleFonts.lato(
                  color: isDark ? Colors.grey[300] : Colors.grey[700],
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              style: TextButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                backgroundColor:
                    isDark ? const Color(0xFF2D2D2D) : Colors.grey[50],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                  side: BorderSide(
                    color: isDark
                        ? Colors.white.withOpacity(0.1)
                        : Colors.grey.withOpacity(0.2),
                    width: 1,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSkipDialog(BuildContext context, bool isDark) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: isDark ? const Color(0xFF1A1A1A) : Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          contentPadding: const EdgeInsets.all(28),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.orange.withOpacity(0.2),
                      Colors.orange.withOpacity(0.1),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.warning_amber_rounded,
                  color: Colors.orange,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  "Skip Profile Setup?",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : const Color(0xFF2C1810),
                  ),
                ),
              ),
            ],
          ),
          content: Text(
            "You can complete your profile later from the settings. However, a complete profile helps you find better matches!",
            style: GoogleFonts.lato(
              fontSize: 15,
              color: isDark ? Colors.grey[400] : Colors.grey[700],
              height: 1.6,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              style: TextButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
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
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: Text(
                "Skip for Now",
                style: GoogleFonts.lato(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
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
