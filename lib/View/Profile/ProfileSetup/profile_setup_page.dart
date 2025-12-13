import 'package:flutter/material.dart';
import 'package:bright_weddings/Helper/responsive.dart';
import 'package:bright_weddings/View/Profile/ProfileSetup/profile_setup_mobile.dart';
import 'package:bright_weddings/View/Profile/ProfileSetup/profile_setup_tablet.dart';
import 'package:bright_weddings/View/Profile/ProfileSetup/profile_setup_desktop.dart';

/// Profile setup page that appears after successful registration.
/// Allows users to complete their profile details before accessing the dashboard.
/// This widget uses the Responsive pattern to provide different layouts for
/// mobile, tablet, and desktop/laptop screens.
class ProfileSetupPage extends StatelessWidget {
  const ProfileSetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Responsive(
      mobile: ProfileSetupMobile(),
      tablet: ProfileSetupTablet(),
      desktop: ProfileSetupDesktop(),
    );
  }
}
