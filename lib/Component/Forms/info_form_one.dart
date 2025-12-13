import 'package:bright_weddings/Component/Buttons/hollow_button.dart';
import 'package:bright_weddings/Component/Buttons/submit_button.dart';
import 'package:bright_weddings/Component/TextFields/input_field.dart';
import 'package:bright_weddings/Controller/new_registration_controller.dart';
import 'package:bright_weddings/Component/Forms/info_form_two.dart';
import 'package:bright_weddings/Helper/responsive.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class InfoFormOne extends StatelessWidget {
  final VoidCallback onNext;

  InfoFormOne({super.key, required this.onNext});

  final NewRegistrationController controller =
      Get.find<NewRegistrationController>();

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bool isDesktop = Responsive.isDesktop(context);
    final bool isTablet = Responsive.isTablet(context);

    // Responsive padding
    final double horizontalPadding = isDesktop ? 32 : (isTablet ? 24 : 16);
    final double formPadding = isDesktop ? 28 : (isTablet ? 24 : 20);

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Card - hide on desktop as it has its own left panel
          if (!isDesktop) ...[
            _buildHeaderCard(context, isDark, isTablet),
            const SizedBox(height: 20),
          ],
          
          // Form Card
          Container(
            padding: EdgeInsets.all(formPadding),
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
                      padding: EdgeInsets.all(isDesktop ? 10 : 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE91E63).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.person, color: const Color(0xFFE91E63), size: isDesktop ? 24 : 20),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      "Personal Information",
                      style: GoogleFonts.poppins(
                        fontSize: isDesktop ? 20 : (isTablet ? 19 : 18),
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: isDesktop ? 28 : 20),
                
                // For desktop/tablet, use a two-column layout for some fields
                if (isDesktop || isTablet) ...[
                  // Name Field - full width
                  _buildInputField("Full Name", "Enter your full name", 
                      controller.nameController, Icons.person_outline, isDark, isDesktop),
                  
                  // Date and Photo Row
                  _buildDateAndPhotoUpload(isDark, isDesktop),
                  SizedBox(height: isDesktop ? 20 : 16),
                  
                  // Caste and Subcaste in a row on desktop
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _buildInputField("Caste", "Enter your caste", 
                            controller.castController, Icons.group_outlined, isDark, isDesktop),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildInputField("Subcaste", "Enter your subcaste", 
                            controller.subCastController, Icons.groups_outlined, isDark, isDesktop),
                      ),
                    ],
                  ),
                  
                  // Profile For Dropdown
                  _buildDropDown(isDark, isDesktop),
                ] else ...[
                  // Mobile layout - single column
                  // Name Field
                  _buildInputField("Full Name", "Enter your full name", 
                      controller.nameController, Icons.person_outline, isDark, false),
                  
                  // Email Field
                  _buildInputField("Email", "Enter email address", 
                      controller.emailController, Icons.email_outlined, isDark, false,
                      keyboardType: TextInputType.emailAddress),
                  
                  // Date and Photo Row
                  _buildDateAndPhotoUpload(isDark, false),
                  const SizedBox(height: 16),
                  
                  // Caste Field
                  _buildInputField("Caste", "Enter your caste", 
                      controller.castController, Icons.group_outlined, isDark, false),
                  
                  // Subcaste Field
                  _buildInputField("Subcaste", "Enter your subcaste", 
                      controller.subCastController, Icons.groups_outlined, isDark, false),
                  
                  // Profile For Dropdown
                  _buildDropDown(isDark, false),
                  
                  // Gender Dropdown
                  _buildGenderDropdown(isDark, false),
                ],
                
                SizedBox(height: isDesktop ? 32 : 24),
                
                // Submit Button
                _buildSubmitButton(isDark, isDesktop),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildHeaderCard(BuildContext context, bool isDark, bool isTablet) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 24 : 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFE91E63), Color(0xFFFF6B6B)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFE91E63).withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Find Your",
                  style: GoogleFonts.lato(
                    fontSize: isTablet ? 16 : 14,
                    color: Colors.white70,
                  ),
                ),
                Text(
                  "Life Partner",
                  style: GoogleFonts.poppins(
                    fontSize: isTablet ? 30 : 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Complete your profile to get better matches",
                  style: GoogleFonts.lato(
                    fontSize: isTablet ? 15 : 13,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(isTablet ? 20 : 16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.favorite,
              size: isTablet ? 48 : 40,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(String label, String hint, TextEditingController textController, IconData icon, bool isDark, bool isDesktop, {TextInputType keyboardType = TextInputType.text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: isDesktop ? 15 : 14,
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
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black87,
              fontSize: isDesktop ? 15 : 14,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: GoogleFonts.lato(
                color: isDark ? Colors.grey[500] : Colors.grey[500],
                fontSize: isDesktop ? 15 : 14,
              ),
              prefixIcon: Icon(
                icon,
                color: const Color(0xFFE91E63),
                size: isDesktop ? 22 : 20,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16, 
                vertical: isDesktop ? 16 : 14,
              ),
            ),
          ),
        ),
        SizedBox(height: isDesktop ? 20 : 16),
      ],
    );
  }

  Widget _buildDropDown(bool isDark, bool isDesktop) {
    List<String> options = ["Self", "Brother", "Sister", "Friend", "Relative"];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Profile For",
          style: GoogleFonts.poppins(
            fontSize: isDesktop ? 15 : 14,
            color: isDark ? Colors.grey[400] : Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Obx(() => Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF2D2D2D) : Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
            ),
          ),
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              prefixIcon: Icon(
                Icons.family_restroom,
                color: const Color(0xFFE91E63),
                size: isDesktop ? 22 : 20,
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16, 
                vertical: isDesktop ? 16 : 14,
              ),
              border: InputBorder.none,
            ),
            dropdownColor: isDark ? const Color(0xFF2D2D2D) : Colors.white,
            hint: Text(
              "Select who this profile is for",
              style: GoogleFonts.lato(
                fontSize: isDesktop ? 15 : 14,
                color: isDark ? Colors.grey[500] : Colors.grey[500],
              ),
            ),
            value: controller.selectedProfileFor.value.isEmpty
                ? null
                : controller.selectedProfileFor.value,
            items: options.map((String option) {
              return DropdownMenuItem<String>(
                value: option,
                child: Text(
                  option,
                  style: GoogleFonts.poppins(
                    fontSize: isDesktop ? 15 : 14,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              );
            }).toList(),
            onChanged: (String? newValue) {
              if (newValue != null) {
                controller.updateProfileFor(newValue);
              }
            },
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: isDark ? Colors.grey[400] : Colors.grey[600],
            ),
          ),
        )),
        SizedBox(height: isDesktop ? 20 : 16),
      ],
    );
  }

  Widget _buildGenderDropdown(bool isDark, bool isDesktop) {
    List<String> genderOptions = ["Male", "Female"];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Gender",
          style: GoogleFonts.poppins(
            fontSize: isDesktop ? 15 : 14,
            color: isDark ? Colors.grey[400] : Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Obx(() => Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF2D2D2D) : Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
            ),
          ),
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              prefixIcon: Icon(
                Icons.person,
                color: const Color(0xFFE91E63),
                size: isDesktop ? 22 : 20,
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16, 
                vertical: isDesktop ? 16 : 14,
              ),
              border: InputBorder.none,
            ),
            dropdownColor: isDark ? const Color(0xFF2D2D2D) : Colors.white,
            hint: Text(
              "Select gender",
              style: GoogleFonts.lato(
                fontSize: isDesktop ? 15 : 14,
                color: isDark ? Colors.grey[500] : Colors.grey[500],
              ),
            ),
            value: controller.selectedGender.value.isEmpty
                ? null
                : controller.selectedGender.value,
            items: genderOptions.map((String option) {
              return DropdownMenuItem<String>(
                value: option,
                child: Text(
                  option,
                  style: GoogleFonts.poppins(
                    fontSize: isDesktop ? 15 : 14,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              );
            }).toList(),
            onChanged: (String? newValue) {
              if (newValue != null) {
                controller.selectedGender.value = newValue;
              }
            },
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: isDark ? Colors.grey[400] : Colors.grey[600],
            ),
          ),
        )),
        SizedBox(height: isDesktop ? 20 : 16),
      ],
    );
  }

  Widget _buildDateAndPhotoUpload(bool isDark, bool isDesktop) {
    return Row(
      children: [
        // Birthdate Picker
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Birthdate",
                style: GoogleFonts.poppins(
                  fontSize: isDesktop ? 15 : 14,
                  color: isDark ? Colors.grey[400] : Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Obx(() => GestureDetector(
                onTap: () => controller.pickDate(Get.context!),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12, 
                    vertical: isDesktop ? 16 : 14,
                  ),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF2D2D2D) : Colors.grey[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        color: const Color(0xFFE91E63),
                        size: isDesktop ? 20 : 18,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          controller.formattedDate.value,
                          style: GoogleFonts.lato(
                            fontSize: isDesktop ? 15 : 13,
                            color: controller.formattedDate.value == NewRegistrationController.kDefaultDateText
                                ? (isDark ? Colors.grey[500] : Colors.grey[500])
                                : (isDark ? Colors.white : Colors.black87),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              )),
            ],
          ),
        ),
        SizedBox(width: isDesktop ? 16 : 12),
        
        // Photo Upload Button
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Profile Photo",
                style: GoogleFonts.poppins(
                  fontSize: isDesktop ? 15 : 14,
                  color: isDark ? Colors.grey[400] : Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Obx(() => GestureDetector(
                onTap: () => controller.pickFile(FileType.image),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12, 
                    vertical: isDesktop ? 16 : 14,
                  ),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF2D2D2D) : Colors.grey[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.camera_alt,
                        color: const Color(0xFFE91E63),
                        size: isDesktop ? 20 : 18,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          controller.selectedFileName.value == NewRegistrationController.kDefaultPhotoText 
                              ? NewRegistrationController.kDefaultPhotoText
                              : controller.selectedFileName.value.length > 12
                                  ? '${controller.selectedFileName.value.substring(0, 12)}...'
                                  : controller.selectedFileName.value,
                          style: GoogleFonts.lato(
                            fontSize: isDesktop ? 15 : 13,
                            color: controller.selectedFileName.value == NewRegistrationController.kDefaultPhotoText
                                ? (isDark ? Colors.grey[500] : Colors.grey[500])
                                : (isDark ? Colors.white : Colors.black87),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              )),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton(bool isDark, bool isDesktop) {
    return SizedBox(
      width: double.infinity,
      height: isDesktop ? 56 : 54,
      child: ElevatedButton(
        onPressed: onNext,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE91E63),
          foregroundColor: Colors.white,
          elevation: 4,
          shadowColor: const Color(0xFFE91E63).withOpacity(0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Continue",
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward, size: 20),
          ],
        ),
      ),
    );
  }

  TextStyle _labelStyle() {
    return GoogleFonts.poppins(
      fontSize: 16,
      color: Colors.black,
      fontWeight: FontWeight.w500,
    );
  }
}
