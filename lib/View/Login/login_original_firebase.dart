import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import '../Dashboard/dashboard_mob.dart';
import '../Profile/ProfileSetup/profile_setup_page.dart';
import '../../Controller/firebase_auth_controller.dart';
import '../../Controller/new_registration_controller.dart';
import '../../Controller/firestore_data_controller.dart';

class LoginOriginalFirebase extends StatefulWidget {
  final bool startWithRegister;

  const LoginOriginalFirebase({Key? key, this.startWithRegister = false})
      : super(key: key);

  @override
  State<LoginOriginalFirebase> createState() => _LoginOriginalFirebaseState();
}

class _LoginOriginalFirebaseState extends State<LoginOriginalFirebase> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  String _errorMessage = '';
  late bool _isRegistering;
  bool _obscurePassword = true;

  // Get the Firebase Auth Controller
  final FirebaseAuthController authController =
      Get.put(FirebaseAuthController());

  // Firebase Web API Key
  final String _apiKey = "AIzaSyCfcn_q14Wc-AnYPshuJWHtAEzP_Jxf3Bo";

  // Responsive breakpoints
  static const double _mobileBreakpoint = 600;
  static const double _tabletBreakpoint = 1000;

  @override
  void initState() {
    super.initState();
    _isRegistering = widget.startWithRegister;
  }

  Future<void> _authenticateWithFirebase() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      setState(() {
        _errorMessage = 'Please fill in all fields';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      String url;
      if (_isRegistering) {
        url =
            'https://identitytoolkit.googleapis.com/v1/accounts:signUp?key=$_apiKey';
      } else {
        url =
            'https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?key=$_apiKey';
      }

      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'email': _emailController.text.trim(),
          'password': _passwordController.text,
          'returnSecureToken': true,
        }),
      );

      final responseData = json.decode(response.body);

      if (response.statusCode == 200) {
        final idToken = responseData['idToken'];
        final email = responseData['email'];
        final localId = responseData['localId'];

        setState(() {
          _errorMessage = _isRegistering
              ? "Welcome to Bright Weddings! Account created successfully."
              : "Welcome back! Login successful.";
        });

        await Future.delayed(Duration(seconds: 1));

        authController.login(email, idToken, localId);

        // For new registrations, go directly to profile setup
        if (_isRegistering) {
          // Reset the form state for new registration
          final registrationController = Get.find<NewRegistrationController>();
          registrationController.resetForm();
          Get.offAll(() => ProfileSetupPage());
        } else {
          // For existing users, check if profile is completed
          setState(() {
            _errorMessage = "Checking profile status...";
          });

          // Initialize FirestoreDataController if not already
          FirestoreDataController firestoreController;
          if (Get.isRegistered<FirestoreDataController>()) {
            firestoreController = Get.find<FirestoreDataController>();
          } else {
            firestoreController = Get.put(FirestoreDataController());
          }

          final profileCompleted =
              await firestoreController.checkProfileCompleted(localId, idToken);

          if (profileCompleted) {
            // Profile is complete, go to dashboard
            Get.offAll(() => DashboardMob());
          } else {
            // Profile not complete, go to profile setup
            final registrationController =
                Get.find<NewRegistrationController>();
            registrationController.resetForm();
            Get.offAll(() => ProfileSetupPage());
          }
        }
      } else {
        String errorMessage = 'Authentication failed';

        if (responseData['error'] != null) {
          final errorCode = responseData['error']['message'];

          switch (errorCode) {
            case 'EMAIL_EXISTS':
              errorMessage =
                  'This email is already registered. Please sign in instead.';
              break;
            case 'EMAIL_NOT_FOUND':
              errorMessage =
                  'No user found with this email. Please register first.';
              break;
            case 'INVALID_PASSWORD':
              errorMessage = 'Incorrect password. Please try again.';
              break;
            case 'USER_DISABLED':
              errorMessage = 'This account has been disabled.';
              break;
            case 'TOO_MANY_ATTEMPTS_TRY_LATER':
              errorMessage = 'Too many attempts. Please try again later.';
              break;
            case 'INVALID_EMAIL':
              errorMessage = 'Please enter a valid email address.';
              break;
            case 'WEAK_PASSWORD':
              errorMessage = 'Password should be at least 6 characters.';
              break;
            default:
              errorMessage = 'Authentication failed: $errorCode';
          }
        }

        setState(() {
          _errorMessage = errorMessage;
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage =
            'Network error. Please check your connection and try again.';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= _tabletBreakpoint;
    final isTablet =
        screenWidth >= _mobileBreakpoint && screenWidth < _tabletBreakpoint;

    return Scaffold(
      appBar: isDesktop
          ? null
          : AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: Color(0xFF8B4513)),
                onPressed: () => Get.back(),
              ),
            ),
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF8E8D8), // Light peachy
              Color(0xFFF3D48A), // Golden
              Color(0xFFE8C468), // Darker gold
            ],
          ),
        ),
        child: isDesktop
            ? _buildDesktopLayout(context)
            : _buildMobileTabletLayout(context, isTablet),
      ),
    );
  }

  // Desktop/Laptop layout with side-by-side design
  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      children: [
        // Left side - Branding section
        Expanded(
          child: Container(
            padding: EdgeInsets.all(60),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFFFA726),
                  Color(0xFFFF7043),
                ],
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back button for desktop
                IconButton(
                  icon: Icon(Icons.arrow_back, color: Colors.white, size: 28),
                  onPressed: () => Get.back(),
                ),
                Spacer(),
                // Logo/Icon
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  child: Image.asset(
                    "assets/images/vector_wedding.png", // <-- Change to your image path
                    width: 80,
                    height: 80,
                    fit: BoxFit.contain,
                  ),
                ),

                SizedBox(height: 20),
                Text(
                  'Bright Weddings',
                  style: GoogleFonts.pacifico(
                    fontSize: 48,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  'Find your perfect match with our trusted matrimony services.',
                  style: GoogleFonts.roboto(
                    fontSize: 22,
                    color: Colors.white.withOpacity(0.9),
                    height: 1.5,
                  ),
                ),
                SizedBox(height: 40),
                // Features list
                _buildFeatureItem(Icons.verified_user, 'Verified Profiles'),
                SizedBox(height: 16),
                _buildFeatureItem(Icons.security, 'Safe & Secure'),
                SizedBox(height: 16),
                _buildFeatureItem(Icons.people, 'Thousands of Matches'),
                Spacer(),
              ],
            ),
          ),
        ),
        // Right side - Login form
        Expanded(
          child: Container(
            color: Colors.white,
            child: Center(
              child: SingleChildScrollView(
                child: Container(
                  constraints: BoxConstraints(maxWidth: 450),
                  padding: EdgeInsets.all(50),
                  child: _buildLoginForm(context, isDesktop: true),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Feature item widget for desktop layout
  Widget _buildFeatureItem(IconData icon, String text) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        SizedBox(width: 12),
        Text(
          text,
          style: GoogleFonts.roboto(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // Mobile and Tablet layout
  Widget _buildMobileTabletLayout(BuildContext context, bool isTablet) {
    final horizontalPadding = isTablet ? 60.0 : 20.0;
    final formMaxWidth = isTablet ? 500.0 : double.infinity;

    return SingleChildScrollView(
      child: Column(
        children: [
          // Top Section with Logo and Title
          Container(
            height:
                MediaQuery.of(context).size.height * (isTablet ? 0.35 : 0.4),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 60),
                // Logo/Icon
                Container(
                  padding: EdgeInsets.all(isTablet ? 25 : 20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.favorite,
                    size: isTablet ? 70 : 60,
                    color: Color(0xFF8B4513),
                  ),
                ),
                SizedBox(height: isTablet ? 35 : 30),
                // App Title
                Text(
                  'Bright Weddings',
                  style: TextStyle(
                    fontSize: isTablet ? 38 : 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF8B4513),
                    letterSpacing: 1.2,
                    shadows: [
                      Shadow(
                        color: Colors.white.withOpacity(0.5),
                        offset: Offset(1, 1),
                        blurRadius: 3,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Find your perfect match',
                  style: TextStyle(
                    fontSize: isTablet ? 18 : 16,
                    color: Color(0xFF8B4513).withOpacity(0.8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // Login Form Section
          Center(
            child: Container(
              constraints: BoxConstraints(maxWidth: formMaxWidth),
              margin: EdgeInsets.symmetric(horizontal: horizontalPadding),
              padding: EdgeInsets.all(isTablet ? 40 : 30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: _buildLoginForm(context, isDesktop: false),
            ),
          ),

          SizedBox(height: 30),

          // Footer
          Text(
            '© 2025 Bright Weddings. All rights reserved.',
            style: TextStyle(
              color: Color(0xFF8B4513).withOpacity(0.6),
              fontSize: 12,
            ),
          ),

          SizedBox(height: 30),
        ],
      ),
    );
  }

  // Shared login form widget
  Widget _buildLoginForm(BuildContext context, {required bool isDesktop}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Form Header
        Text(
          _isRegistering ? 'Create Account' : 'Welcome Back',
          style: TextStyle(
            fontSize: isDesktop ? 32 : 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF8B4513),
          ),
          textAlign: TextAlign.center,
        ),

        SizedBox(height: 8),

        Text(
          _isRegistering
              ? 'Join thousands of happy couples'
              : 'Sign in to continue your journey',
          style: TextStyle(
            fontSize: isDesktop ? 16 : 14,
            color: Colors.grey[600],
          ),
          textAlign: TextAlign.center,
        ),

        SizedBox(height: isDesktop ? 40 : 30),

        // Email Field
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: TextField(
            controller: _emailController,
            decoration: InputDecoration(
              labelText: 'Email Address',
              prefixIcon: Icon(Icons.email_outlined, color: Color(0xFFF3D48A)),
              border: InputBorder.none,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              labelStyle: TextStyle(color: Colors.grey[600]),
            ),
            keyboardType: TextInputType.emailAddress,
          ),
        ),

        SizedBox(height: 20),

        // Password Field
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: TextField(
            controller: _passwordController,
            obscureText: _obscurePassword,
            decoration: InputDecoration(
              labelText: 'Password',
              prefixIcon: Icon(Icons.lock_outline, color: Color(0xFFF3D48A)),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey[600],
                ),
                onPressed: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
              ),
              border: InputBorder.none,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              labelStyle: TextStyle(color: Colors.grey[600]),
            ),
          ),
        ),

        SizedBox(height: 20),

        // Error/Success Message
        if (_errorMessage.isNotEmpty)
          Container(
            padding: EdgeInsets.all(12),
            margin: EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: _errorMessage.contains('successful') ||
                      _errorMessage.contains('Welcome')
                  ? Colors.green[50]
                  : Colors.red[50],
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: _errorMessage.contains('successful') ||
                        _errorMessage.contains('Welcome')
                    ? Colors.green[200]!
                    : Colors.red[200]!,
              ),
            ),
            child: Text(
              _errorMessage,
              style: TextStyle(
                color: _errorMessage.contains('successful') ||
                        _errorMessage.contains('Welcome')
                    ? Colors.green[800]
                    : Colors.red[800],
                fontSize: 13,
              ),
              textAlign: TextAlign.center,
            ),
          ),

        // Login/Register Button
        Container(
          height: isDesktop ? 60 : 55,
          child: ElevatedButton(
            onPressed: _isLoading ? null : _authenticateWithFirebase,
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFF3D48A),
              foregroundColor: Colors.white,
              elevation: 5,
              shadowColor: Color(0xFFF3D48A).withOpacity(0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            child: _isLoading
                ? SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    _isRegistering ? 'Create Account' : 'Sign In',
                    style: TextStyle(
                      fontSize: isDesktop ? 18 : 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
          ),
        ),

        SizedBox(height: 20),

        // Toggle between login and register
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _isRegistering
                  ? 'Already have an account? '
                  : "Don't have an account? ",
              style: TextStyle(color: Colors.grey[600]),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _isRegistering = !_isRegistering;
                  _errorMessage = '';
                });
              },
              child: Text(
                _isRegistering ? 'Sign In' : 'Sign Up',
                style: TextStyle(
                  color: Color(0xFFF3D48A),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),

        // Forgot Password (for login only)
        if (!_isRegistering) ...[
          SizedBox(height: 10),
          TextButton(
            onPressed: () async {
              try {
                await FirebaseAuth.instance.sendPasswordResetEmail(
                  email: _emailController.text,
                );
              } catch (e) {
                setState(() {
                  _errorMessage = 'Error: ${e.toString()}';
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Error: ${e.toString()}")),
                );
              }
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Password reset email sent")),
              );
            },
            child: Text(
              'Forgot Password?',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
