import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:bright_weddings/View/Login/login_original_firebase.dart';
import 'package:page_transition/page_transition.dart';
import 'package:animate_do/animate_do.dart';

class LoginHome extends StatefulWidget {
  const LoginHome({super.key});

  @override
  State<LoginHome> createState() => _LoginHomeState();
}

class _LoginHomeState extends State<LoginHome>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;
  String? selectedRole;
  bool hide = false;

  // Guard so we don't push multiple times if the animation completes repeatedly.
  bool _isNavigating = false;

  // Responsive breakpoints
  static const double _mobileBreakpoint = 600;
  static const double _tabletBreakpoint = 1000;

  @override
  void initState() {
    super.initState();

    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 30.0)
        .animate(_scaleController)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed && !_isNavigating) {
          _isNavigating = true;

          // Determine target page based on selected role
          final targetPage = (selectedRole == "Login")
              ? LoginOriginalFirebase(startWithRegister: false)
              : LoginOriginalFirebase(startWithRegister: true);

          Navigator.push(
            context,
            PageTransition(type: PageTransitionType.fade, child: targetPage),
          ).then((_) {
            // When coming back, reset animation and show buttons again
            if (mounted) {
              setState(() {
                hide = false;
                selectedRole = null;
              });
              _scaleController.reverse(); // Animate back to original
            }
            _isNavigating = false;
          });
        }
      });
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= _tabletBreakpoint;
    final isTablet = screenWidth >= _mobileBreakpoint && screenWidth < _tabletBreakpoint;

    return Scaffold(
      body: isDesktop
          ? _buildDesktopLayout(context)
          : _buildMobileTabletLayout(context, isTablet),
    );
  }

  // Desktop layout with side-by-side design
  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      children: [
        // Left side - Background image and content
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/brightWedding.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomRight,
                  colors: [
                    Colors.black.withOpacity(.9),
                    Colors.black.withOpacity(.4),
                  ],
                ),
              ),
              padding: EdgeInsets.all(60),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  FadeInUp(
                    duration: Duration(milliseconds: 1000),
                    child: Text(
                      "Connecting Hearts,\nJoining Lives",
                      style: GoogleFonts.playfairDisplay(
                        color: const Color.fromARGB(223, 241, 214, 214),
                        height: 1.2,
                        fontSize: 52,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  FadeInUp(
                    duration: Duration(milliseconds: 1200),
                    child: Text(
                      "Find your perfect match with our trusted matrimony services",
                      style: GoogleFonts.roboto(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Right side - Login/Register buttons
        Expanded(
          child: Container(
            color: Colors.white,
            padding: EdgeInsets.all(60),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo/Icon
                Container(
                  padding: EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Color(0xFFFFA726).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.favorite,
                    size: 60,
                    color: Color(0xFFFFA726),
                  ),
                ),
                SizedBox(height: 30),
                Text(
                  "Bright Weddings",
                  style: GoogleFonts.pacifico(
                    fontSize: 36,
                    color: Color(0xFF8B4513),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 60),
                // Login Button
                _buildDesktopButton(
                  context,
                  "Login",
                  Color(0xFFFFA726),
                  Colors.white,
                ),
                SizedBox(height: 20),
                // Register Button
                _buildDesktopButton(
                  context,
                  "Register",
                  Colors.white,
                  Color(0xFFFFA726),
                  isOutlined: true,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopButton(
    BuildContext context,
    String text,
    Color backgroundColor,
    Color textColor, {
    bool isOutlined = false,
  }) {
    return Container(
      width: 280,
      height: 55,
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            hide = true;
            selectedRole = text;
          });
          _scaleController.forward();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          elevation: isOutlined ? 0 : 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
            side: isOutlined
                ? BorderSide(color: Color(0xFFFFA726), width: 2)
                : BorderSide.none,
          ),
        ),
        child: Text(
          text,
          style: GoogleFonts.roboto(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // Mobile and Tablet layout
  Widget _buildMobileTabletLayout(BuildContext context, bool isTablet) {
    final buttonWidth = isTablet ? 350.0 : double.infinity;
    final horizontalPadding = isTablet ? 80.0 : 30.0;
    final fontSize = isTablet ? 48.0 : 40.0;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/brightWedding.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomRight,
            colors: [
              Colors.black.withOpacity(.9),
              Colors.black.withOpacity(.4),
            ],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 30),
          child: Column(
            crossAxisAlignment: isTablet ? CrossAxisAlignment.center : CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              FadeInUp(
                duration: Duration(milliseconds: 1000),
                child: Text(
                  "Connecting Hearts, Joining Lives",
                  textAlign: isTablet ? TextAlign.center : TextAlign.left,
                  style: TextStyle(
                    color: const Color.fromARGB(223, 241, 214, 214),
                    height: 1.2,
                    fontSize: fontSize,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              SizedBox(height: isTablet ? 20 : 13),
              Center(
                child: Container(
                  width: buttonWidth,
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        hide = true;
                        selectedRole = "Login";
                      });
                      _scaleController.forward();
                    },
                    child: AnimatedBuilder(
                      animation: _scaleController,
                      builder: (context, child) => Transform.scale(
                        scale: _scaleAnimation.value,
                        child: FadeInUp(
                          duration: Duration(milliseconds: 1500),
                          child: Container(
                            height: isTablet ? 55 : 50,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(223, 241, 214, 214),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Center(
                              child: hide == false
                                  ? Text(
                                      "Login",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: isTablet ? 18 : 16,
                                      ),
                                    )
                                  : Container(),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: Container(
                  width: buttonWidth,
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        hide = true;
                        selectedRole = "Register";
                      });
                      _scaleController.forward();
                    },
                    child: AnimatedBuilder(
                      animation: _scaleController,
                      builder: (context, child) => Transform.scale(
                        scale: _scaleAnimation.value,
                        child: FadeInUp(
                          duration: Duration(milliseconds: 1500),
                          child: Container(
                            height: isTablet ? 55 : 50,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(223, 241, 214, 214),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Center(
                              child: hide == false
                                  ? Text(
                                      "Register",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: isTablet ? 18 : 16,
                                      ),
                                    )
                                  : Container(),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: isTablet ? 50 : 30),
            ],
          ),
        ),
      ),
    );
  }
}
