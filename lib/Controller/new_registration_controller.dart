import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'dart:convert';
import 'dart:typed_data';
import 'dart:io';
import 'package:bright_weddings/Controller/firestore_data_controller.dart';
import 'package:bright_weddings/Controller/firebase_auth_controller.dart';

class NewRegistrationController extends GetxController {
  // Constants for default values
  static const String kDefaultPhotoText = "Upload Photo";
  static const String kDefaultDateText = "Select Date";
  static const String kDefaultBloodGroup = "A+ve";
  
  // Firestore controller for backend integration
  late FirestoreDataController _firestoreController;
  
  @override
  void onInit() {
    super.onInit();
    _initFirestoreController();
  }
  
  void _initFirestoreController() {
    if (Get.isRegistered<FirestoreDataController>()) {
      _firestoreController = Get.find<FirestoreDataController>();
    } else {
      _firestoreController = Get.put(FirestoreDataController());
    }
  }
  
  // Loading state for save operations
  var isSaving = false.obs;
  var saveError = ''.obs;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController castController = TextEditingController();
  final TextEditingController subCastController = TextEditingController();
  final TextEditingController devakController = TextEditingController();
  final TextEditingController rasController = TextEditingController();
  final TextEditingController ganController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController educationController = TextEditingController();
  final TextEditingController demandController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController familyTypeController = TextEditingController();
  final TextEditingController fathersNameController = TextEditingController();
  final TextEditingController mothersNameController = TextEditingController();
  final TextEditingController jobTypeController = TextEditingController();
  final TextEditingController bioController = TextEditingController();
  final TextEditingController interestsController = TextEditingController();
  final TextEditingController hobbiesController = TextEditingController();
  final TextEditingController religionController = TextEditingController();
  final TextEditingController motherTongueController = TextEditingController();
  final TextEditingController maritalStatusController = TextEditingController();

  var currentFormIndex = 0.obs;
  var selectedBloodGroup = kDefaultBloodGroup.obs;
  var selectedGender = "Male".obs;
  var selectedFile = Rxn<PlatformFile>();
  var selectedFileName = kDefaultPhotoText.obs;
  var selectedDate = Rxn<DateTime>();
  var formattedDate = kDefaultDateText.obs;
  var selectedFileUnicode = ''.obs;
  var selectedProfileFor = "".obs;

  var bloodGroups = <String>[
    "A+ve",
    "B+ve",
    "AB+ve",
    "O+ve",
    "A-ve",
    "B-ve",
    "AB-ve",
    "O-ve",
  ];

  void updateProfileFor(String value) {
    selectedProfileFor.value = value;
  }

  void showPopUp(BuildContext context) {
    // Log that the popup was requested (helps debugging when taps don't register)
    print('NewRegistrationController.showPopUp called');

    // Use a modal bottom sheet which is reliably visible across layouts
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: bloodGroups
                .map((bg) => ListTile(
                      title: Text(bg),
                      onTap: () {
                        selectedBloodGroup.value = bg;
                        Navigator.of(ctx).pop();
                      },
                    ))
                .toList(),
          ),
        );
      },
    );
  }

  Future<void> pickFile(FileType fileType) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: fileType,
        allowMultiple: false,
      );

      if (result != null) {
        selectedFile.value = result.files.first;
        selectedFileName.value = selectedFile.value!.name;
        if (fileType == FileType.image) {
          Uint8List? fileBytes;
          if (selectedFile.value!.bytes != null) {
            fileBytes = selectedFile.value!.bytes;
          } else if (selectedFile.value!.path != null) {
            File file = File(selectedFile.value!.path!);
            fileBytes = await file.readAsBytes();
          }
          if (fileBytes != null) {
            String base64String = base64Encode(fileBytes);
            selectedFileUnicode.value = base64String;
          } else {
            selectedFileUnicode.value = '';
          }
        } else {
          selectedFileUnicode.value = '';
        }
      } else {
        print('File selection canceled.');
      }
    } catch (e) {
      print('Error picking file: $e');
    }
  }

  Future<void> pickDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate.value ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    selectedDate.value = pickedDate;
    formattedDate.value = DateFormat('dd-MM-yyyy').format(pickedDate!);
    print('Selected date: ${formattedDate.value}');
  }

  /// **Reset form state for new registration**
  void resetForm() {
    currentFormIndex.value = 0;
    nameController.clear();
    castController.clear();
    subCastController.clear();
    devakController.clear();
    rasController.clear();
    ganController.clear();
    addressController.clear();
    phoneController.clear();
    educationController.clear();
    demandController.clear();
    emailController.clear();
    cityController.clear();
    ageController.clear();
    heightController.clear();
    familyTypeController.clear();
    fathersNameController.clear();
    mothersNameController.clear();
    jobTypeController.clear();
    bioController.clear();
    interestsController.clear();
    hobbiesController.clear();
    religionController.clear();
    motherTongueController.clear();
    maritalStatusController.clear();
    selectedBloodGroup.value = kDefaultBloodGroup;
    selectedGender.value = "Male";
    selectedFile.value = null;
    selectedFileName.value = kDefaultPhotoText;
    selectedDate.value = null;
    formattedDate.value = kDefaultDateText;
    selectedFileUnicode.value = '';
    selectedProfileFor.value = "";
    isSaving.value = false;
    saveError.value = '';
  }
  
  /// **Get profile data as a Map for saving**
  Map<String, dynamic> getProfileData() {
    return {
      'name': nameController.text,
      'caste': castController.text,
      'subcaste': subCastController.text,
      'devak': devakController.text,
      'ras': rasController.text,
      'gan': ganController.text,
      'address': addressController.text,
      'phone': phoneController.text,
      'education': educationController.text,
      'demands': demandController.text,
      'email': emailController.text,
      'city': cityController.text,
      'age': ageController.text,
      'height': heightController.text,
      'familyType': familyTypeController.text,
      'fathersName': fathersNameController.text,
      'mothersName': mothersNameController.text,
      'jobType': jobTypeController.text,
      'bio': bioController.text,
      'interests': interestsController.text,
      'hobbies': hobbiesController.text,
      'religion': religionController.text,
      'motherTongue': motherTongueController.text,
      'maritalStatus': maritalStatusController.text,
      'bloodGroup': selectedBloodGroup.value,
      'gender': selectedGender.value,
      'birthdate': formattedDate.value != kDefaultDateText ? formattedDate.value : '',
      'profileFor': selectedProfileFor.value,
      'photoBase64': selectedFileUnicode.value,
      'photoFileName': selectedFileName.value != kDefaultPhotoText ? selectedFileName.value : '',
    };
  }

  /// **Save profile to Firestore**
  Future<bool> saveProfileToFirestore() async {
    try {
      isSaving.value = true;
      saveError.value = '';
      
      // Get current user ID and token from FirebaseAuthController
      String? userId;
      String? authToken;
      
      if (Get.isRegistered<FirebaseAuthController>()) {
        final authController = Get.find<FirebaseAuthController>();
        userId = authController.userId.value;
        authToken = authController.userToken.value;
      }
      
      if (userId == null || userId.isEmpty) {
        saveError.value = 'User not authenticated. Please login again.';
        Get.snackbar("Error", saveError.value,
            backgroundColor: Colors.red, colorText: Colors.white);
        return false;
      }
      
      final profileData = getProfileData();
      
      final success = await _firestoreController.saveUserProfile(
        userId,
        profileData,
        authToken,
      );
      
      if (success) {
        Get.snackbar(
          "Success",
          "Profile saved successfully!",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        return true;
      } else {
        saveError.value = _firestoreController.errorMessage.value;
        Get.snackbar(
          "Error",
          saveError.value.isNotEmpty ? saveError.value : "Failed to save profile",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return false;
      }
    } catch (e) {
      saveError.value = 'Error saving profile: $e';
      Get.snackbar("Error", saveError.value,
          backgroundColor: Colors.red, colorText: Colors.white);
      print("Exception in saveProfileToFirestore: $e");
      return false;
    } finally {
      isSaving.value = false;
    }
  }

  /// **Register User Method**
  Future<bool> registerUser() async {
    try {
      isSaving.value = true;

      // Ensure required fields are not empty
      if (rasController.text.isEmpty ||
          ganController.text.isEmpty ||
          addressController.text.isEmpty ||
          phoneController.text.isEmpty ||
          educationController.text.isEmpty) {
        Get.snackbar("Error", "Please fill in all required fields.",
            backgroundColor: Colors.red, colorText: Colors.white);
        return false; // Registration fails if required fields are empty
      }

      // Save profile to Firestore
      final success = await saveProfileToFirestore();
      
      if (success) {
        print("User Registered and profile saved: ${nameController.text}");
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print("Error: $e");
      return false;
    } finally {
      isSaving.value = false;
    }
  }
}
