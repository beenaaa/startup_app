import 'dart:ui'; // For ImageFilter.blur()
import 'package:flutter/material.dart';
import 'package:startup/Investor/view_request_status.dart';

import '../login.dart';
import 'change_password.dart';
import 'send_system_feedback.dart';
import 'view_notification.dart';
import 'view_profile.dart';
import 'view_startup idea recommendation.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: InvestorHome(),
  ));
}

class InvestorHome extends StatefulWidget {
  const InvestorHome({Key? key}) : super(key: key);

  @override
  State<InvestorHome> createState() => _InvestorHomeState();
}

class _InvestorHomeState extends State<InvestorHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FF),

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(90),
        child: AppBar(
          elevation: 0,
          centerTitle: true,
          title: const Text(
            "Investor Dashboard",
            style: TextStyle(
              fontSize: 23,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF6366F1),
                  Color(0xFF4F46E5),
                  Color(0xFF3B82F6),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeroCard(),

              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.all(18.0),
                child: GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  children: [
                    _featureCard(Icons.person_outline, "Profile"),
                    _featureCard(Icons.lightbulb_outline, "Startup Ideas"),
                    _featureCard(Icons.assignment_outlined, "Request Status"),
                    _featureCard(Icons.feedback_outlined, "Feedback"),
                    // _featureCard(Icons.recommend_sharp , "recommendation"),
                    _featureCard(Icons.lock_outline, "Change Password"),
                    _featureCard(Icons.notifications_none, "Notifications"),
                    _featureCard(Icons.logout, "Logout"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🌟 Premium Investor Hero Section
  Widget _buildHeroCard() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF4F46E5), Color(0xFF3B82F6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(26),
          child: Column(
            children: [
              CircleAvatar(
                radius: 45,
                backgroundColor: Colors.white24,
                child: const Icon(Icons.account_circle,
                    size: 70, color: Colors.white),
              ),
              const SizedBox(height: 15),

              const Text(
                "Welcome Back, Investor!",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                "Discover potential startups and help shape the future.",
                style: TextStyle(color: Colors.white70, fontSize: 15),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 18),

              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.explore),
                label: const Text("Explore Opportunities"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.deepPurple,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🌟 Modern Rounded Tiles
  Widget _featureCard(IconData icon, String title) {
    return InkWell(
      onTap: () {
        switch (title) {
          case "Profile":
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => ViewProfilePage(title: '')));
            break;

          case "Startup Ideas":
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => StartupRecommendationPage()));
            break;


          // case "recommendation":
          //   Navigator.push(
          //       context,
          //       MaterialPageRoute(
          //           builder: (_) => recommendationpagePage(title: '')));
          //   break;

          case "Request Status":
            Navigator.push(
                context, MaterialPageRoute(builder: (_) => ViewRequestPage()));
            break;

          case "Feedback":
            Navigator.push(
                context, MaterialPageRoute(builder: (_) => NewfeedbackPage()));
            break;

          case "Change Password":
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => MyChangePasswordPage(title: '')));
            break;

          case "Notifications":
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) =>
                        View_notificationpagePage(title: '')));
            break;

          case "Logout":
            Navigator.push(
                context, MaterialPageRoute(builder: (_) => Loginpage()));
            break;
        }
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.deepPurple.withOpacity(0.12),
              blurRadius: 12,
              spreadRadius: 1,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 45, color: Colors.deepPurple),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
