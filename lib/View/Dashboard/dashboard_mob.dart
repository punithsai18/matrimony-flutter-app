import 'package:bright_weddings/Component/AppBar/header/head.dart';
import 'package:bright_weddings/View/Dashboard/chat.dart';
import 'package:bright_weddings/View/Profile/ProfileDetails/profile_details.dart';
import 'package:bright_weddings/View/Discover/discover_page.dart';
import 'package:bright_weddings/View/Matches/matches_page.dart';
import 'package:bright_weddings/Component/Navigation/bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardMob extends StatefulWidget {
  DashboardMob({super.key});

  @override
  _DashboardMobState createState() => _DashboardMobState();
}

class _DashboardMobState extends State<DashboardMob> {
  final List<Map<String, dynamic>> newProfiles = [
    {
      "name": "Nandana",
      "age": 26,
      "location": "Bangalore",
      "image": "assets/images/profile1.png",
      "isVerified": true,
      "isOnline": true,
    },
    {
      "name": "Arjun",
      "age": 28,
      "location": "Mumbai",
      "image": "assets/images/profile2.png",
      "isVerified": true,
      "isOnline": false,
    },
    {
      "name": "Priya",
      "age": 25,
      "location": "Delhi",
      "image": "assets/images/profile3.png",
      "isVerified": false,
      "isOnline": true,
    },
    {
      "name": "Rahul",
      "age": 30,
      "location": "Chennai",
      "image": "assets/images/profile4.png",
      "isVerified": true,
      "isOnline": false,
    },
  ];

  final List<Map<String, dynamic>> recommendations = [
    {
      "name": "Sneha",
      "age": 24,
      "location": "Hyderabad",
      "occupation": "Artist",
      "image": "assets/images/profile5.png",
      "matchPercentage": 95,
      "interests": ["Art", "Photography", "Dance"],
      "bio": "Creative soul passionate about art and photography. Love exploring new places and cultures through my lens.",
    },
    {
      "name": "Kavya",
      "age": 25,
      "location": "Pune",
      "occupation": "Doctor",
      "image": "assets/images/profile1.png",
      "matchPercentage": 90,
      "interests": ["Yoga", "Travel", "Music"],
      "bio": "Medical professional dedicated to helping others. Enjoy practicing yoga and traveling to serene destinations.",
    },
    {
      "name": "Meera",
      "age": 27,
      "location": "Bangalore",
      "occupation": "Designer",
      "image": "assets/images/profile3.png",
      "matchPercentage": 88,
      "interests": ["Design", "Reading", "Travel"],
      "bio": "UI/UX designer with a love for creating beautiful experiences. Bookworm and travel enthusiast.",
    },
  ];

  // Responsive breakpoints
  static const double _tabletBreakpoint = 600;
  static const double _desktopBreakpoint = 1200;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= _desktopBreakpoint;
    final isTablet = screenWidth >= _tabletBreakpoint && screenWidth < _desktopBreakpoint;

    return PopScope(
      child: Scaffold(
        backgroundColor:
            isDark ? const Color(0xFF121212) : const Color(0xFFF8F9FA),
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(80),
          child: Header(),
        ),
        body: SafeArea(
          child: isDesktop
              ? _buildDesktopLayout(isDark)
              : isTablet
                  ? _buildTabletLayout(isDark)
                  : _buildMobileLayout(isDark),
        ),
        bottomNavigationBar: isDesktop ? null : const AppBottomNavBar(currentIndex: 0),
      ),
    );
  }

  // Desktop layout with grid
  Widget _buildDesktopLayout(bool isDark) {
    return Row(
      children: [
        // Left sidebar with quick actions
        Container(
          width: 280,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Quick Actions",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              SizedBox(height: 20),
              _buildSidebarAction(
                  Icons.explore, "Discover", const Color(0xFFE91E63),
                  () => Get.to(() => DiscoverPage()), isDark),
              _buildSidebarAction(Icons.favorite, "Matches", const Color(0xFF4CAF50),
                  () => Get.to(() => const MatchesPage()), isDark),
              _buildSidebarAction(Icons.chat_bubble, "Messages", Colors.blue,
                  () => Get.to(() => const Chat()), isDark),
              _buildSidebarAction(Icons.person, "Profile", Colors.orange,
                  () => Get.to(() => const ProfileDetails()), isDark),
            ],
          ),
        ),
        // Main content area
        Expanded(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _buildWelcomeBanner(isDark, isDesktop: true)),
              SliverToBoxAdapter(child: _buildSearchBar(isDark, isDesktop: true)),
              SliverToBoxAdapter(
                child: _buildSectionHeader("New Profiles",
                    onViewAll: () {}, isDark: isDark),
              ),
              SliverToBoxAdapter(child: _buildNewProfilesGrid(isDark)),
              SliverToBoxAdapter(
                child: _buildSectionHeader("Recommended for You",
                    onViewAll: () {}, isDark: isDark),
              ),
              SliverToBoxAdapter(child: _buildRecommendationsGrid(isDark)),
              const SliverToBoxAdapter(child: SizedBox(height: 40)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSidebarAction(IconData icon, String label, Color color,
      VoidCallback onTap, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(icon, color: color, size: 24),
              SizedBox(width: 16),
              Text(
                label,
                style: GoogleFonts.lato(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Tablet layout
  Widget _buildTabletLayout(bool isDark) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _buildWelcomeBanner(isDark, isTablet: true)),
        SliverToBoxAdapter(child: _buildSearchBar(isDark, isTablet: true)),
        SliverToBoxAdapter(child: _buildQuickActions(isDark)),
        SliverToBoxAdapter(
          child: _buildSectionHeader("New Profiles",
              onViewAll: () {}, isDark: isDark),
        ),
        SliverToBoxAdapter(child: _buildNewProfilesGrid(isDark, crossAxisCount: 3)),
        SliverToBoxAdapter(
          child: _buildSectionHeader("Recommended for You",
              onViewAll: () {}, isDark: isDark),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) =>
                _buildRecommendationCard(recommendations[index], isDark),
            childCount: recommendations.length,
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 20)),
      ],
    );
  }

  // Mobile layout
  Widget _buildMobileLayout(bool isDark) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _buildWelcomeBanner(isDark)),
        SliverToBoxAdapter(child: _buildSearchBar(isDark)),
        SliverToBoxAdapter(child: _buildQuickActions(isDark)),
        SliverToBoxAdapter(
          child: _buildSectionHeader("New Profiles",
              onViewAll: () {}, isDark: isDark),
        ),
        SliverToBoxAdapter(child: _buildNewProfilesCarousel(isDark)),
        SliverToBoxAdapter(
          child: _buildSectionHeader("Recommended for You",
              onViewAll: () {}, isDark: isDark),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) =>
                _buildRecommendationCard(recommendations[index], isDark),
            childCount: recommendations.length,
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 20)),
      ],
    );
  }

  Widget _buildWelcomeBanner(bool isDark, {bool isDesktop = false, bool isTablet = false}) {
    final horizontalPadding = isDesktop ? 40.0 : 16.0;
    final containerPadding = isDesktop ? 32.0 : 20.0;
    
    return Container(
      margin: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 16),
      padding: EdgeInsets.all(containerPadding),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xFFE91E63), const Color(0xFFFFA726)],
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
                    fontSize: isDesktop ? 20 : 16,
                    color: Colors.white70,
                  ),
                ),
                Text(
                  "Perfect Match!",
                  style: GoogleFonts.poppins(
                    fontSize: isDesktop ? 28 : 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: isDesktop ? 16 : 12),
                ElevatedButton(
                  onPressed: () => Get.to(() => DiscoverPage()),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFFE91E63),
                    padding: EdgeInsets.symmetric(
                        horizontal: isDesktop ? 28 : 20, 
                        vertical: isDesktop ? 14 : 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    "Start Discovering",
                    style: GoogleFonts.lato(
                        fontWeight: FontWeight.bold, 
                        fontSize: isDesktop ? 15 : 13),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: isDesktop ? 100 : 80,
            height: isDesktop ? 100 : 80,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.favorite,
              size: isDesktop ? 50 : 40,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(bool isDark, {bool isDesktop = false, bool isTablet = false}) {
    final horizontalPadding = isDesktop ? 40.0 : 16.0;
    
    return Container(
      margin: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.2 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: isDark ? Colors.grey[400] : Colors.grey),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search for your partner...",
                hintStyle: GoogleFonts.lato(
                    color: isDark ? Colors.grey[400] : Colors.grey),
                border: InputBorder.none,
              ),
              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFE91E63),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.tune, color: Colors.white, size: 18),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(bool isDark) {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildQuickActionItem(
              Icons.explore,
              "Discover",
              const Color(0xFFE91E63),
              () => Get.to(() => DiscoverPage()),
              isDark),
          _buildQuickActionItem(
              Icons.favorite,
              "Matches",
              const Color(0xFF4CAF50),
              () => Get.to(() => const MatchesPage()),
              isDark),
          _buildQuickActionItem(Icons.chat_bubble, "Messages", Colors.blue,
              () => Get.to(() => const Chat()), isDark),
          _buildQuickActionItem(Icons.person, "Profile", Colors.orange,
              () => Get.to(() => const ProfileDetails()), isDark),
        ],
      ),
    );
  }

  Widget _buildQuickActionItem(IconData icon, String label, Color color,
      VoidCallback onTap, bool isDark) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.lato(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title,
      {required VoidCallback onViewAll, required bool isDark}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          TextButton(
            onPressed: onViewAll,
            child: Row(
              children: [
                Text(
                  "View All",
                  style: GoogleFonts.lato(
                    color: const Color(0xFFE91E63),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.arrow_forward_ios,
                    size: 12, color: Color(0xFFE91E63)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNewProfilesCarousel(bool isDark) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: newProfiles.length,
        itemBuilder: (context, index) {
          return _buildNewProfileCard(newProfiles[index], isDark);
        },
      ),
    );
  }

  Widget _buildNewProfilesGrid(bool isDark, {int crossAxisCount = 4}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.75,
        ),
        itemCount: newProfiles.length,
        itemBuilder: (context, index) {
          return _buildNewProfileCard(newProfiles[index], isDark, isGrid: true);
        },
      ),
    );
  }

  Widget _buildRecommendationsGrid(bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 2.5,
        ),
        itemCount: recommendations.length,
        itemBuilder: (context, index) {
          return _buildRecommendationCard(recommendations[index], isDark, isGrid: true);
        },
      ),
    );
  }

  Widget _buildNewProfileCard(Map<String, dynamic> profile, bool isDark, {bool isGrid = false}) {
    return GestureDetector(
      onTap: () => Get.to(() => DiscoverPage()),
      child: Container(
        width: isGrid ? null : 150,
        margin: isGrid ? EdgeInsets.zero : const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.3 : 0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                profile["image"],
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: isDark ? Colors.grey[800] : Colors.grey[300],
                    child:
                        const Icon(Icons.person, size: 50, color: Colors.grey),
                  );
                },
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.7),
                    ],
                  ),
                ),
              ),
              // Profile Info
              Positioned(
                bottom: 12,
                left: 12,
                right: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${profile['name']}, ${profile['age']}",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.location_on,
                            color: Colors.white70, size: 12),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            profile['location'],
                            style: GoogleFonts.lato(
                              fontSize: 11,
                              color: Colors.white70,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecommendationCard(Map<String, dynamic> profile, bool isDark, {bool isGrid = false}) {
    return Container(
      margin: isGrid ? EdgeInsets.zero : const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.2 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => Get.to(() => DiscoverPage()),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Profile Image
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    profile["image"],
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: isDark ? Colors.grey[800] : Colors.grey[300],
                        child: const Icon(Icons.person,
                            size: 30, color: Colors.grey),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Profile Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            "${profile['name']}, ${profile['age']}",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFF4CAF50),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            "${profile['matchPercentage']}%",
                            style: GoogleFonts.lato(
                              fontSize: 10,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.location_on,
                            size: 12,
                            color: isDark ? Colors.grey[400] : Colors.grey),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            "${profile['location']} • ${profile['occupation']}",
                            style: GoogleFonts.lato(
                              fontSize: 12,
                              color: isDark ? Colors.grey[400] : Colors.grey[600],
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    // Add bio if available
                    if (profile['bio'] != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        profile['bio'],
                        style: GoogleFonts.lato(
                          fontSize: 11,
                          color: isDark ? Colors.grey[400] : Colors.grey[700],
                          height: 1.3,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),

              // Action Button
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFE91E63).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.favorite_outline,
                    color: Color(0xFFE91E63), size: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
