import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:bright_weddings/Component/Buttons/hollow_button.dart';
import 'package:bright_weddings/Component/Buttons/submit_button.dart';
import 'package:bright_weddings/Component/TextFields/input_field.dart';
import 'package:bright_weddings/Controller/new_registration_controller.dart';
import 'package:bright_weddings/Helper/colors.dart';
import 'package:bright_weddings/Helper/responsive.dart';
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
          // Info Card - hide on desktop as it has its own left panel
          if (!isDesktop) ...[
            _buildInfoCard(isDark, isTablet),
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
                      child: Icon(Icons.description_outlined, color: const Color(0xFFE91E63), size: isDesktop ? 24 : 20),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      "Additional Details",
                      style: GoogleFonts.poppins(
                        fontSize: isDesktop ? 20 : (isTablet ? 19 : 18),
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: isDesktop ? 28 : 20),
                
                // For desktop/tablet, use optimized layout
                if (isDesktop || isTablet) ...[
                  // Row 1: Ras, Gan, Address
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _buildInputField("Ras", "Enter Ras", 
                            controller.rasController, Icons.star_outline, isDark, isDesktop),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildInputField("Gan", "Enter Gan", 
                            controller.ganController, Icons.category_outlined, isDark, isDesktop),
                      ),
                    ],
                  ),
                  
                  // Address Field - full width
                  _buildInputField("Address", "Enter your address", 
                      controller.addressController, Icons.location_on_outlined, isDark, isDesktop),
                  
                  // Row 2: Phone, Blood Group, Education
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _buildInputField("Phone Number", "Enter phone number", 
                            controller.phoneController, Icons.phone_outlined, isDark, isDesktop,
                            keyboardType: TextInputType.phone),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildBloodGroupDropdown(context, isDark, isDesktop),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildInputField("Education", "Enter education", 
                            controller.educationController, Icons.school_outlined, isDark, isDesktop),
                      ),
                    ],
                  ),
                  
                  // Row 3: Email, City, Gender
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _buildInputField("Email", "Enter email address", 
                            controller.emailController, Icons.email_outlined, isDark, isDesktop,
                            keyboardType: TextInputType.emailAddress),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildInputField("City", "Enter city", 
                            controller.cityController, Icons.location_city_outlined, isDark, isDesktop),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildGenderDropdown(context, isDark, isDesktop),
                      ),
                    ],
                  ),
                  
                  // Row 4: Age, Height, Family Type
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _buildInputField("Age", "Enter age", 
                            controller.ageController, Icons.cake_outlined, isDark, isDesktop,
                            keyboardType: TextInputType.number),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildInputField("Height", "Enter height", 
                            controller.heightController, Icons.height_outlined, isDark, isDesktop),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildInputField("Family Type", "Enter family type", 
                            controller.familyTypeController, Icons.family_restroom_outlined, isDark, isDesktop),
                      ),
                    ],
                  ),
                  
                  // Row 5: Father's Name, Mother's Name, Job Type
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _buildInputField("Father's Name", "Enter father's name", 
                            controller.fathersNameController, Icons.person_outlined, isDark, isDesktop),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildInputField("Mother's Name", "Enter mother's name", 
                            controller.mothersNameController, Icons.person_outlined, isDark, isDesktop),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildInputField("Job Type", "Enter job type", 
                            controller.jobTypeController, Icons.work_outlined, isDark, isDesktop),
                      ),
                    ],
                  ),
                  
                  // Row 6: Religion, Mother Tongue, Marital Status
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _buildInputField("Religion", "Enter religion", 
                            controller.religionController, Icons.church_outlined, isDark, isDesktop),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildInputField("Mother Tongue", "Enter mother tongue", 
                            controller.motherTongueController, Icons.language_outlined, isDark, isDesktop),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildInputField("Marital Status", "Enter marital status", 
                            controller.maritalStatusController, Icons.favorite_outline, isDark, isDesktop),
                      ),
                    ],
                  ),
                  
                  // Bio, Interests, Hobbies - Full width fields
                  _buildMultilineField("About Me / Bio", "Write something about yourself...", 
                      controller.bioController, Icons.person_outline, isDark, isDesktop, 4),
                  _buildMultilineField("Interests", "Enter your interests (e.g., Travel, Music, Reading...)", 
                      controller.interestsController, Icons.interests_outlined, isDark, isDesktop, 2),
                  _buildMultilineField("Hobbies", "Enter your hobbies (e.g., Photography, Cooking...)", 
                      controller.hobbiesController, Icons.sports_esports_outlined, isDark, isDesktop, 2),
                  
                  // Row 7: Devak and Demands
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _buildInputField("Devak", "Enter Devak (Optional)", 
                            controller.devakController, Icons.auto_awesome_outlined, isDark, isDesktop),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildInputField("Partner Preferences", "Enter preferences (Optional)", 
                            controller.demandController, Icons.favorite_outline, isDark, isDesktop),
                      ),
                    ],
                  ),
                ] else ...[
                  // Mobile layout - single column with some rows
                  // Ras & Gan Row
                  Row(
                    children: [
                      Expanded(
                        child: _buildInputField("Ras", "Enter Ras", 
                            controller.rasController, Icons.star_outline, isDark, false),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildInputField("Gan", "Enter Gan", 
                            controller.ganController, Icons.category_outlined, isDark, false),
                      ),
                    ],
                  ),
                  
                  // Address Field
                  _buildInputField("Address", "Enter your address", 
                      controller.addressController, Icons.location_on_outlined, isDark, false),
                  
                  // Phone Number Field
                  _buildInputField("Phone Number", "Enter phone number", 
                      controller.phoneController, Icons.phone_outlined, isDark, false,
                      keyboardType: TextInputType.phone),
                  
                  // Blood Group & Education Row
                  Row(
                    children: [
                      Expanded(
                        child: _buildBloodGroupDropdown(context, isDark, false),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildInputField("Education", "Enter education", 
                            controller.educationController, Icons.school_outlined, isDark, false),
                      ),
                    ],
                  ),
                  
                  // Email & City Row
                  Row(
                    children: [
                      Expanded(
                        child: _buildInputField("Email", "Enter email", 
                            controller.emailController, Icons.email_outlined, isDark, false,
                            keyboardType: TextInputType.emailAddress),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildInputField("City", "Enter city", 
                            controller.cityController, Icons.location_city_outlined, isDark, false),
                      ),
                    ],
                  ),
                  
                  // Gender Dropdown
                  _buildGenderDropdown(context, isDark, false),
                  
                  // Age & Height Row
                  Row(
                    children: [
                      Expanded(
                        child: _buildInputField("Age", "Enter age", 
                            controller.ageController, Icons.cake_outlined, isDark, false,
                            keyboardType: TextInputType.number),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildInputField("Height", "Enter height", 
                            controller.heightController, Icons.height_outlined, isDark, false),
                      ),
                    ],
                  ),
                  
                  // Family Type
                  _buildInputField("Family Type", "Enter family type", 
                      controller.familyTypeController, Icons.family_restroom_outlined, isDark, false),
                  
                  // Father's & Mother's Name Row
                  Row(
                    children: [
                      Expanded(
                        child: _buildInputField("Father's Name", "Enter father's name", 
                            controller.fathersNameController, Icons.person_outlined, isDark, false),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildInputField("Mother's Name", "Enter mother's name", 
                            controller.mothersNameController, Icons.person_outlined, isDark, false),
                      ),
                    ],
                  ),
                  
                  // Job Type
                  _buildInputField("Job Type", "Enter job type", 
                      controller.jobTypeController, Icons.work_outlined, isDark, false),
                  
                  // Religion & Mother Tongue Row
                  Row(
                    children: [
                      Expanded(
                        child: _buildInputField("Religion", "Enter religion", 
                            controller.religionController, Icons.church_outlined, isDark, false),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildInputField("Mother Tongue", "Enter mother tongue", 
                            controller.motherTongueController, Icons.language_outlined, isDark, false),
                      ),
                    ],
                  ),
                  
                  // Marital Status
                  _buildInputField("Marital Status", "Enter marital status", 
                      controller.maritalStatusController, Icons.favorite_outline, isDark, false),
                  
                  // Bio, Interests, Hobbies
                  _buildMultilineField("About Me / Bio", "Write something about yourself...", 
                      controller.bioController, Icons.person_outline, isDark, false, 4),
                  _buildMultilineField("Interests", "Enter your interests (e.g., Travel, Music, Reading...)", 
                      controller.interestsController, Icons.interests_outlined, isDark, false, 2),
                  _buildMultilineField("Hobbies", "Enter your hobbies (e.g., Photography, Cooking...)", 
                      controller.hobbiesController, Icons.sports_esports_outlined, isDark, false, 2),
                  
                  // Devak Field
                  _buildInputField("Devak", "Enter Devak (Optional)", 
                      controller.devakController, Icons.auto_awesome_outlined, isDark, false),
                  
                  // Demands Field
                  _buildInputField("Partner Preferences", "Enter preferences (Optional)", 
                      controller.demandController, Icons.favorite_outline, isDark, false),
                ],
                
                SizedBox(height: isDesktop ? 32 : 24),
                
                // Buttons Row
                _buildButtonsRow(isDark, isDesktop),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildInfoCard(bool isDark, bool isTablet) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 20 : 16),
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
            padding: EdgeInsets.all(isTablet ? 12 : 10),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.tips_and_updates,
              color: Colors.orange,
              size: isTablet ? 28 : 24,
            ),
          ),
          SizedBox(width: isTablet ? 16 : 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Almost Done!",
                  style: GoogleFonts.poppins(
                    fontSize: isTablet ? 18 : 16,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.orange[800],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "Fill in these details to complete your profile",
                  style: GoogleFonts.lato(
                    fontSize: isTablet ? 14 : 13,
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
      IconData icon, bool isDark, bool isDesktop, {TextInputType keyboardType = TextInputType.text}) {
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

  Widget _buildBloodGroupDropdown(BuildContext context, bool isDark, bool isDesktop) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Blood Group",
          style: GoogleFonts.poppins(
            fontSize: isDesktop ? 15 : 14,
            color: isDark ? Colors.grey[400] : Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Obx(() => GestureDetector(
          onTap: () => _showBloodGroupPicker(context, isDark),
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
                  Icons.bloodtype,
                  color: const Color(0xFFE91E63),
                  size: isDesktop ? 22 : 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    controller.selectedBloodGroup.value,
                    style: GoogleFonts.lato(
                      fontSize: isDesktop ? 15 : 14,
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
        SizedBox(height: isDesktop ? 20 : 16),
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

  Widget _buildGenderDropdown(BuildContext context, bool isDark, bool isDesktop) {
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
        Obx(() => GestureDetector(
          onTap: () => _showGenderPicker(context, isDark, genderOptions),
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
                  Icons.person,
                  color: const Color(0xFFE91E63),
                  size: isDesktop ? 22 : 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    controller.selectedGender.value,
                    style: GoogleFonts.lato(
                      fontSize: isDesktop ? 15 : 14,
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
        SizedBox(height: isDesktop ? 20 : 16),
      ],
    );
  }

  void _showGenderPicker(BuildContext context, bool isDark, List<String> genderOptions) {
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
                  "Select Gender",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              ),
              const Divider(),
              ...genderOptions.map((gender) => ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE91E63).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.person, color: Color(0xFFE91E63), size: 18),
                ),
                title: Text(
                  gender,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: isDark ? Colors.white : Colors.black87,
                    fontWeight: controller.selectedGender.value == gender 
                        ? FontWeight.bold 
                        : FontWeight.normal,
                  ),
                ),
                trailing: controller.selectedGender.value == gender
                    ? const Icon(Icons.check_circle, color: Color(0xFFE91E63))
                    : null,
                onTap: () {
                  controller.selectedGender.value = gender;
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

  Widget _buildMultilineField(String label, String hint, TextEditingController textController, 
      IconData icon, bool isDark, bool isDesktop, int maxLines) {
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
            maxLines: maxLines,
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
              prefixIcon: Padding(
                padding: const EdgeInsets.only(bottom: 50.0),
                child: Icon(
                  icon,
                  color: const Color(0xFFE91E63),
                  size: isDesktop ? 22 : 20,
                ),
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

  Widget _buildButtonsRow(bool isDark, bool isDesktop) {
    return Obx(() {
      final isSaving = controller.isSaving.value;
      
      return Row(
        children: [
          // Back Button
          Expanded(
            child: SizedBox(
              height: isDesktop ? 56 : 54,
              child: OutlinedButton.icon(
                onPressed: isSaving ? null : onBack,
                icon: Icon(Icons.arrow_back, size: isDesktop ? 20 : 18),
                label: Text(
                  "Back",
                  style: GoogleFonts.poppins(
                    fontSize: isDesktop ? 16 : 15,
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
          SizedBox(width: isDesktop ? 16 : 12),
          // Save & Continue Button
          Expanded(
            flex: 2,
            child: SizedBox(
              height: isDesktop ? 56 : 54,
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
                              fontSize: isDesktop ? 16 : 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(Icons.check, size: isDesktop ? 22 : 20),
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
