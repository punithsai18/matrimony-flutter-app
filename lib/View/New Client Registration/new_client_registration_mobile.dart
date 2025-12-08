import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:bright_weddings/Component/Forms/info_form_one.dart'; 

class NewClientRegistrationMobile extends StatefulWidget {
  @override
  _NewClientRegistrationMobileState createState() => _NewClientRegistrationMobileState();
}

class _NewClientRegistrationMobileState extends State<NewClientRegistrationMobile> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();


  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String? _gender = 'Male';

  // Responsive breakpoints
  static const double _mobileBreakpoint = 600;
  static const double _tabletBreakpoint = 1000;

  Future<void> registerUser() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      await _firestore.collection("users").doc(userCredential.user!.uid).set({
        "fullName": _nameController.text.trim(),
        "email": _emailController.text.trim(),
        "phone": _phoneController.text.trim(),
        "gender": _gender,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Registration Successful!")),
      );

      Navigator.pushReplacementNamed(context, "/home");
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Registration Failed: ${e.toString()}")),
      );
    }
  }

  void goToInfoPage() {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => InfoFormOne(onNext: () {}),
    ),
  );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= _mobileBreakpoint && screenWidth < _tabletBreakpoint;
    
    // Responsive values
    final horizontalPadding = isTablet ? 60.0 : 16.0;
    final formMaxWidth = isTablet ? 500.0 : double.infinity;
    final titleFontSize = isTablet ? 28.0 : 24.0;
    final subtitleFontSize = isTablet ? 14.0 : 10.0;
    final fieldSpacing = isTablet ? 16.0 : 10.0;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Register",
          style: GoogleFonts.pacifico(fontSize: isTablet ? 28 : 24, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Color(0xFFF57C00),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 16.0),
          child: Container(
            constraints: BoxConstraints(maxWidth: formMaxWidth),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Join Bright Weddings!",
                    style: GoogleFonts.lobster(fontSize: titleFontSize, fontWeight: FontWeight.bold, color: Color(0xFFF57C00)),
                  ),
                  Text(
                    "Find your Life Partner Easily and Fast",
                    style: GoogleFonts.lobster(fontSize: subtitleFontSize, fontWeight: FontWeight.normal, color: Color.fromARGB(255, 91, 90, 89)),
                  ),
                  SizedBox(height: isTablet ? 30 : 20),
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: "Full Name",
                      labelStyle: GoogleFonts.roboto(fontSize: 16, fontWeight: FontWeight.w500),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.0),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: EdgeInsets.symmetric(vertical: isTablet ? 18 : 16, horizontal: 20),
                      prefixIcon: Icon(Icons.person, color: Color(0xFFF57C00)),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: fieldSpacing),
                  TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: "Email",
                      labelStyle: GoogleFonts.roboto(fontSize: 16, fontWeight: FontWeight.w500),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.0),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: EdgeInsets.symmetric(vertical: isTablet ? 18 : 16, horizontal: 20),
                      prefixIcon: Icon(Icons.email, color: Color(0xFFF57C00)),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$").hasMatch(value)) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: fieldSpacing),
                  TextFormField(
                    controller: _phoneController,
                    decoration: InputDecoration(
                      labelText: "Phone Number",
                      labelStyle: GoogleFonts.roboto(fontSize: 16, fontWeight: FontWeight.w500),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.0),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: EdgeInsets.symmetric(vertical: isTablet ? 18 : 16, horizontal: 20),
                      prefixIcon: Icon(Icons.phone, color: Color(0xFFF57C00)),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your phone number';
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: fieldSpacing),
                  DropdownButtonFormField<String>(
                    value: _gender,
                    decoration: InputDecoration(
                      labelText: "Gender",
                      labelStyle: GoogleFonts.roboto(fontSize: 16, fontWeight: FontWeight.w500),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.0),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: EdgeInsets.symmetric(vertical: isTablet ? 18 : 16, horizontal: 20),
                      prefixIcon: Icon(Icons.person_outline, color: Color(0xFFF57C00)),
                    ),
                    items: <String>['Male', 'Female', 'Other']
                        .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _gender = value;
                      });
                    },
                  ),
                  SizedBox(height: fieldSpacing),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: "Password",
                      labelStyle: GoogleFonts.roboto(fontSize: 16, fontWeight: FontWeight.w500),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.0),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: EdgeInsets.symmetric(vertical: isTablet ? 18 : 16, horizontal: 20),
                      prefixIcon: Icon(Icons.lock, color: Color(0xFFF57C00)),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters long';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: fieldSpacing + 3),
                  TextFormField(
                    controller: _confirmPasswordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: "Confirm Password",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.0),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(Icons.lock, color: Color(0xFFF57C00)),
                      contentPadding: EdgeInsets.symmetric(vertical: isTablet ? 18 : 16, horizontal: 20),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm your password';
                      }
                      if (value != _passwordController.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: isTablet ? 30 : 20),
                  SizedBox(
                    width: isTablet ? 200 : null,
                    height: isTablet ? 50 : null,
                    child: ElevatedButton(
                      onPressed: registerUser,
                      child: Text("Register",style: GoogleFonts.roboto(fontSize: isTablet ? 17 : 15, fontWeight: FontWeight.bold,color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: isTablet ? 14 : 1, horizontal: isTablet ? 32 : 24),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        backgroundColor: Color(0xFFFFA726),
                      ),
                    ),
                  ),
                  SizedBox(height: fieldSpacing),
                  TextButton(
                    onPressed: goToInfoPage,
                    child: Text("Add more details", style: GoogleFonts.roboto(fontSize: isTablet ? 17 : 15, fontWeight: FontWeight.bold, color: Colors.white)),
                    style: TextButton.styleFrom(
                      backgroundColor: Color(0xFFF57C00),
                      padding: EdgeInsets.symmetric(vertical: isTablet ? 14 : 1, horizontal: isTablet ? 32 : 24),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
