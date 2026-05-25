import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '../login.dart';

void main() {
  runApp(myApp());
}

class myApp extends StatelessWidget {
  const myApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: registration_user(),
    );
  }
}

class registration_user extends StatefulWidget {
  const registration_user({super.key});

  @override
  State<registration_user> createState() => _registration_userState();
}

class _registration_userState extends State<registration_user> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController nameC = TextEditingController();
  TextEditingController emailC = TextEditingController();
  TextEditingController phoneC = TextEditingController();
  TextEditingController placeC = TextEditingController();
  TextEditingController postC = TextEditingController();
  TextEditingController pinC = TextEditingController();
  TextEditingController qualificationC = TextEditingController();
  TextEditingController skillsC = TextEditingController();
  TextEditingController interested_areaC = TextEditingController();
  TextEditingController UsernameC = TextEditingController();
  TextEditingController passwordC = TextEditingController();

  bool _isLoading = false;

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    bool obscureText = false,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Color(0xFF757575)),
          prefixIcon: Icon(icon, color: Color(0xFF90A4AE)),
          filled: true,
          fillColor: const Color(0xFFF5F5F5),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Color(0xFF42A5F5), width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Colors.red, width: 1),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Colors.red, width: 2),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        ),
        validator: validator,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🌸 Light Gradient Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFFF4E6), Color(0xFFE3F2FD)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Decorative circles
          Positioned(
            top: -50,
            right: -50,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFFFE0B2).withOpacity(0.3),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Custom AppBar
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back, color: Color(0xFF424242)),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Text(
                        "User Registration",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF424242),
                        ),
                      ),
                    ],
                  ),
                ),

                // Scrollable Content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20),

                          // Personal Information Section
                          const Text(
                            "Personal Information",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF424242),
                            ),
                          ),
                          const SizedBox(height: 16),

                          _buildTextField(
                            controller: nameC,
                            label: "Full Name",
                            icon: Icons.person_outline,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty)
                                return "Name is required";
                              return null;
                            },
                          ),

                          _buildTextField(
                            controller: emailC,
                            label: "Email Address",
                            icon: Icons.email_outlined,
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty)
                                return "Email is required";
                              String pattern = r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$";
                              if (!RegExp(pattern).hasMatch(value))
                                return "Enter a valid email";
                              return null;
                            },
                          ),

                          _buildTextField(
                            controller: phoneC,
                            label: "Phone Number",
                            icon: Icons.phone_outlined,
                            keyboardType: TextInputType.phone,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty)
                                return "Phone number required";
                              if (!RegExp(r'^\d{10}$').hasMatch(value))
                                return "Enter 10-digit valid phone number";
                              return null;
                            },
                          ),

                          const SizedBox(height: 10),

                          // Address Section
                          const Text(
                            "Address Details",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF424242),
                            ),
                          ),
                          const SizedBox(height: 16),

                          _buildTextField(
                            controller: placeC,
                            label: "Place",
                            icon: Icons.location_city_outlined,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty)
                                return "Place is required";
                              return null;
                            },
                          ),

                          _buildTextField(
                            controller: postC,
                            label: "Post Office",
                            icon: Icons.markunread_mailbox_outlined,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty)
                                return "Post office is required";
                              return null;
                            },
                          ),

                          _buildTextField(
                            controller: pinC,
                            label: "PIN Code",
                            icon: Icons.pin_outlined,
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty)
                                return "PIN code is required";
                              if (!RegExp(r'^\d{6}$').hasMatch(value))
                                return "Enter valid 6-digit PIN code";
                              return null;
                            },
                          ),

                          const SizedBox(height: 10),

                          // Professional Information Section
                          const Text(
                            "Professional Details",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF424242),
                            ),
                          ),
                          const SizedBox(height: 16),

                          _buildTextField(
                            controller: qualificationC,
                            label: "Qualification",
                            icon: Icons.school_outlined,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty)
                                return "Qualification is required";
                              return null;
                            },
                          ),

                          _buildTextField(
                            controller: skillsC,
                            label: "Skills",
                            icon: Icons.stars_outlined,
                            maxLines: 2,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty)
                                return "Skills are required";
                              return null;
                            },
                          ),

                          _buildTextField(
                            controller: interested_areaC,
                            label: "Area of Interest",
                            icon: Icons.interests_outlined,
                            maxLines: 2,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty)
                                return "Area of interest is required";
                              return null;
                            },
                          ),

                          const SizedBox(height: 10),

                          // Account Information Section
                          const Text(
                            "Account Credentials",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF424242),
                            ),
                          ),
                          const SizedBox(height: 16),

                          _buildTextField(
                            controller: UsernameC,
                            label: "Username",
                            icon: Icons.account_circle_outlined,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty)
                                return "Username is required";
                              return null;
                            },
                          ),

                          _buildTextField(
                            controller: passwordC,
                            label: "Password",
                            icon: Icons.lock_outline,
                            obscureText: true,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty)
                                return "Password is required";
                              if (value.length < 6)
                                return "Password must be at least 6 characters";
                              return null;
                            },
                          ),

                          const SizedBox(height: 10),

                          // Register Button
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF42A5F5),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                elevation: 3,
                                shadowColor: const Color(0xFF42A5F5).withOpacity(0.4),
                              ),
                              onPressed: _isLoading
                                  ? null
                                  : () async {
                                if (!_formKey.currentState!.validate()) {
                                  return;
                                }

                                setState(() {
                                  _isLoading = true;
                                });

                                String name = nameC.text;
                                String email = emailC.text;
                                String phone = phoneC.text;
                                String place = placeC.text;
                                String post = postC.text;
                                String pin = pinC.text;
                                String qualification = qualificationC.text;
                                String skills = skillsC.text;
                                String interested_area = interested_areaC.text;
                                String username = UsernameC.text;
                                String password = passwordC.text;

                                final sh = await SharedPreferences.getInstance();
                                String url = sh.getString("url").toString();

                                try {
                                  var uri = Uri.parse('$url/user_register/');
                                  var request = http.MultipartRequest('POST', uri);

                                  request.fields['name'] = name;
                                  request.fields['email'] = email;
                                  request.fields['phone'] = phone;
                                  request.fields['place'] = place;
                                  request.fields['post'] = post;
                                  request.fields['pin'] = pin;
                                  request.fields['qualification'] = qualification;
                                  request.fields['skills'] = skills;
                                  request.fields['interested_area'] = interested_area;
                                  request.fields['username'] = username;
                                  request.fields['password'] = password;

                                  var response = await request.send();

                                  setState(() {
                                    _isLoading = false;
                                  });

                                  if (response.statusCode == 200) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Registration Successful!'),
                                        backgroundColor: Colors.green,
                                        behavior: SnackBarBehavior.floating,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                    );
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => Loginpage()),
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                            'Registration failed: ${response.reasonPhrase}'),
                                        backgroundColor: Colors.red,
                                        behavior: SnackBarBehavior.floating,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                    );
                                  }
                                } catch (e) {
                                  setState(() {
                                    _isLoading = false;
                                  });
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Error: ${e.toString()}'),
                                      backgroundColor: Colors.red,
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  );
                                }
                              },
                              child: _isLoading
                                  ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                                  : const Text(
                                "Register as User",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          // Login Link
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                "Already have an account? ",
                                style: TextStyle(
                                  color: Color(0xFF757575),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => Loginpage()),
                                  );
                                },
                                child: const Text(
                                  "Login",
                                  style: TextStyle(
                                    color: Color(0xFF42A5F5),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}