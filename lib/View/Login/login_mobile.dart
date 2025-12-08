import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginMobile extends StatefulWidget {
  @override
  _LoginMobileState createState() => _LoginMobileState();
}

class _LoginMobileState extends State<LoginMobile> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  String verificationId = "";
  bool otpSent = false;

  // Responsive breakpoints
  static const double _mobileBreakpoint = 600;
  static const double _tabletBreakpoint = 1000;

  // Email Login
  void loginUser() async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login Successful!")),
      );

      Navigator.pushReplacementNamed(context, "/home");
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login Failed: ${e.toString()}")),
      );
    }
  }

  // Phone Number Login (OTP)
  void sendOTP() async {
  String phoneNumber = phoneController.text.trim();

  // Validate user input
  if (phoneNumber.isEmpty || phoneNumber.length < 10) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Enter a valid phone number")),
    );
    return;
  }

  if (!phoneNumber.startsWith("+")) {
    phoneNumber = "+91$phoneNumber";  
  }

  print("Sending OTP to: $phoneNumber");

  await _auth.verifyPhoneNumber(
    phoneNumber: phoneNumber,
    verificationCompleted: (PhoneAuthCredential credential) async {
      await _auth.signInWithCredential(credential);
      Navigator.pushReplacementNamed(context, "/home");
    },
    verificationFailed: (FirebaseAuthException e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("OTP Verification Failed: ${e.message}")),
      );
    },
    codeSent: (String verificationId, int? resendToken) {
      setState(() {
        this.verificationId = verificationId;
        otpSent = true;
      });
    },
    codeAutoRetrievalTimeout: (String verificationId) {},
  );
}




  void verifyOTP() async {
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: otpController.text.trim(),
      );

      await _auth.signInWithCredential(credential);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login Successful!")),
      );
      Navigator.pushReplacementNamed(context, "/home");
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Invalid OTP")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= _mobileBreakpoint && screenWidth < _tabletBreakpoint;
    
    // Responsive values
    final horizontalPadding = isTablet ? 60.0 : 16.0;
    final formMaxWidth = isTablet ? 500.0 : double.infinity;
    final titleFontSize = isTablet ? 28.0 : 24.0;
    final fieldSpacing = isTablet ? 25.0 : 20.0;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Login",
          style: GoogleFonts.pacifico(fontSize: isTablet ? 28 : 24, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Color(0xFFF57C00),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 16.0),
          child: Container(
            constraints: BoxConstraints(maxWidth: formMaxWidth),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Welcome to Bright Weddings!",
                  style: GoogleFonts.lobster(fontSize: titleFontSize, fontWeight: FontWeight.bold, color: Color(0xFFF57C00)),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: fieldSpacing),

                // Email Field
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(30.0)),
                    prefixIcon: Icon(Icons.email, color: Color(0xFFF57C00)),
                    contentPadding: EdgeInsets.symmetric(vertical: isTablet ? 18 : 16, horizontal: 20),
                  ),
                ),
                SizedBox(height: fieldSpacing),

                // Password Field
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(30.0)),
                    prefixIcon: Icon(Icons.lock, color: Color(0xFFF57C00)),
                    contentPadding: EdgeInsets.symmetric(vertical: isTablet ? 18 : 16, horizontal: 20),
                  ),
                ),
                SizedBox(height: fieldSpacing),

                // Email Login Button
                SizedBox(
                  width: isTablet ? 200 : null,
                  height: isTablet ? 50 : null,
                  child: ElevatedButton(
                    onPressed: loginUser,
                    child: Text(
                      "Login with Email",
                      style: TextStyle(fontSize: isTablet ? 16 : 14),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFFA726),
                      padding: EdgeInsets.symmetric(vertical: isTablet ? 14 : 12, horizontal: isTablet ? 24 : 16),
                    ),
                  ),
                ),

                SizedBox(height: fieldSpacing + 10),

                // Phone Number Field
                TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: "Phone Number",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(30.0)),
                    prefixIcon: Icon(Icons.phone, color: Color(0xFFF57C00)),
                    contentPadding: EdgeInsets.symmetric(vertical: isTablet ? 18 : 16, horizontal: 20),
                  ),
                ),
                SizedBox(height: fieldSpacing),

                // OTP Input Field (Visible only after OTP is sent)
                if (otpSent)
                  Column(
                    children: [
                      TextField(
                        controller: otpController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "Enter OTP",
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30.0)),
                          prefixIcon: Icon(Icons.lock_open, color: Color(0xFFF57C00)),
                          contentPadding: EdgeInsets.symmetric(vertical: isTablet ? 18 : 16, horizontal: 20),
                        ),
                      ),
                      SizedBox(height: fieldSpacing),

                      // Verify OTP Button
                      SizedBox(
                        width: isTablet ? 200 : null,
                        height: isTablet ? 50 : null,
                        child: ElevatedButton(
                          onPressed: verifyOTP,
                          child: Text(
                            "Verify OTP",
                            style: TextStyle(fontSize: isTablet ? 16 : 14),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: EdgeInsets.symmetric(vertical: isTablet ? 14 : 12, horizontal: isTablet ? 24 : 16),
                          ),
                        ),
                      ),
                    ],
                  ),

                // Send OTP Button 
                if (!otpSent)
                  SizedBox(
                    width: isTablet ? 200 : null,
                    height: isTablet ? 50 : null,
                    child: ElevatedButton(
                      onPressed: sendOTP,
                      child: Text(
                        "Send OTP",
                        style: TextStyle(fontSize: isTablet ? 16 : 14),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFFFA726),
                        padding: EdgeInsets.symmetric(vertical: isTablet ? 14 : 12, horizontal: isTablet ? 24 : 16),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
