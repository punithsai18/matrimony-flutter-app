import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:bright_weddings/Component/Buttons/hollow_button.dart';
import 'package:bright_weddings/Component/Buttons/submit_button.dart';
import 'package:bright_weddings/Component/TextFields/input_field.dart';
import 'package:bright_weddings/Controller/new_registration_controller.dart';
import 'package:bright_weddings/Helper/colors.dart';
import 'package:bright_weddings/View/Dashboard/dashboard_mob.dart';
import 'package:bright_weddings/Helper/size_config.dart';

class InfoFormTwo extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback? onNext;

  InfoFormTwo({super.key, required this.onBack, this.onNext});

  final NewRegistrationController controller =
      Get.find<NewRegistrationController>();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Info Card
          _buildInfoCard(isDark),
          const SizedBox(height: 20),
          
          // Form Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(isDark ? 0.3 : 0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Section Title
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE91E63).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.description_outlined, color: Color(0xFFE91E63), size: 20),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      "Additional Details",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                
                // Ras & Gan Row
                Row(
                  children: [
                    Expanded(
                      child: _buildInputField("Ras", "Enter Ras", 
                          controller.rasController, Icons.star_outline, isDark),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildInputField("Gan", "Enter Gan", 
                          controller.ganController, Icons.category_outlined, isDark),
                    ),
                  ],
                ),
                
                // Address Field
                _buildInputField("Address", "Enter your address", 
                    controller.addressController, Icons.location_on_outlined, isDark),
                
                // Phone Number Field
                _buildInputField("Phone Number", "Enter phone number", 
                    controller.phoneController, Icons.phone_outlined, isDark,
                    keyboardType: TextInputType.phone),
                
                // Blood Group & Education Row
                Row(
                  children: [
                    Expanded(
                      child: _buildBloodGroupDropdown(context, isDark),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildInputField("Education", "Enter education", 
                          controller.educationController, Icons.school_outlined, isDark),
                    ),
                  ],
                ),
                
                // Devak Field
                _buildInputField("Devak", "Enter Devak (Optional)", 
                    controller.devakController, Icons.auto_awesome_outlined, isDark),
                
                // Demands Field
                _buildInputField("Partner Preferences", "Enter preferences (Optional)", 
                    controller.demandController, Icons.favorite_outline, isDark),
                
                const SizedBox(height: 24),
                
                // Buttons Row
                _buildButtonsRow(isDark),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildInfoCard(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [const Color(0xFF2D2D2D), const Color(0xFF1E1E1E)]
              : [const Color(0xFFFFF3E0), const Color(0xFFFFE0B2)],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.grey[700]! : Colors.orange.withOpacity(0.3),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.tips_and_updates,
              color: Colors.orange,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Almost Done!",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.orange[800],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "Fill in these details to complete your profile",
                  style: GoogleFonts.lato(
                    fontSize: 13,
                    color: isDark ? Colors.grey[400] : Colors.orange[700],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(String label, String hint, TextEditingController textController, 
      IconData icon, bool isDark, {TextInputType keyboardType = TextInputType.text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: isDark ? Colors.grey[400] : Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF2D2D2D) : Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
            ),
          ),
          child: TextField(
            controller: textController,
            keyboardType: keyboardType,
            style: TextStyle(color: isDark ? Colors.white : Colors.black87),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: GoogleFonts.lato(
                color: isDark ? Colors.grey[500] : Colors.grey[500],
                fontSize: 14,
              ),
              prefixIcon: Icon(
                icon,
                color: const Color(0xFFE91E63),
                size: 20,
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildBloodGroupDropdown(BuildContext context, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Blood Group",
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: isDark ? Colors.grey[400] : Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Obx(() => GestureDetector(
          onTap: () => _showBloodGroupPicker(context, isDark),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF2D2D2D) : Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.bloodtype,
                  color: Color(0xFFE91E63),
                  size: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    controller.selectedBloodGroup.value,
                    style: GoogleFonts.lato(
                      fontSize: 14,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down,
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                ),
              ],
            ),
          ),
        )),
        const SizedBox(height: 16),
      ],
    );
  }

  void _showBloodGroupPicker(BuildContext context, bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Text(
                  "Select Blood Group",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              ),
              const Divider(),
              ...controller.bloodGroups.map((bg) => ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE91E63).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.bloodtype, color: Color(0xFFE91E63), size: 18),
                ),
                title: Text(
                  bg,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: isDark ? Colors.white : Colors.black87,
                    fontWeight: controller.selectedBloodGroup.value == bg 
                        ? FontWeight.bold 
                        : FontWeight.normal,
                  ),
                ),
                trailing: controller.selectedBloodGroup.value == bg
                    ? const Icon(Icons.check_circle, color: Color(0xFFE91E63))
                    : null,
                onTap: () {
                  controller.selectedBloodGroup.value = bg;
                  Navigator.of(ctx).pop();
                },
              )),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildButtonsRow(bool isDark) {
    return Obx(() {
      final isSaving = controller.isSaving.value;
      
      return Row(
        children: [
          // Back Button
          Expanded(
            child: SizedBox(
              height: 54,
              child: OutlinedButton.icon(
                onPressed: isSaving ? null : onBack,
                icon: const Icon(Icons.arrow_back, size: 18),
                label: Text(
                  "Back",
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFE91E63),
                  side: BorderSide(
                    color: isSaving ? Colors.grey : const Color(0xFFE91E63),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Save & Continue Button
          Expanded(
            flex: 2,
            child: SizedBox(
              height: 54,
              child: ElevatedButton(
                onPressed: isSaving ? null : _handleSaveAndContinue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE91E63),
                  foregroundColor: Colors.white,
                  elevation: 4,
                  shadowColor: const Color(0xFFE91E63).withOpacity(0.4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: isSaving
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Save & Continue",
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.check, size: 20),
                        ],
                      ),
              ),
            ),
          ),
        ],
      );
    });
  }
  
  /// Handle save and continue action
  /// Calls onNext if provided, otherwise saves profile and navigates to dashboard
  void _handleSaveAndContinue() {
    if (onNext != null) {
      onNext!();
    } else {
      _saveAndNavigateToDashboard();
    }
  }
  
  /// Fallback method to save profile and navigate to dashboard
  Future<void> _saveAndNavigateToDashboard() async {
    final success = await controller.saveProfileToFirestore();
    if (success) {
      Get.offAll(() => DashboardMob());
    }
  }
}
