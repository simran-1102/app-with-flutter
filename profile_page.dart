import 'package:flutter/material.dart';
import 'login_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool isEditing = false;
  final TextEditingController nameController = TextEditingController(text: "Name");
  final TextEditingController emailController = TextEditingController(text: "email@gmail.com");
  final TextEditingController phoneController = TextEditingController(text: "+91 1234567890");
  final TextEditingController locationController = TextEditingController(text: "City, India");
  final TextEditingController educationController = TextEditingController(text: "Degree");
  final TextEditingController skillsController = TextEditingController(text: "Flutter, Java, Kotlin");

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    locationController.dispose();
    educationController.dispose();
    skillsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.blue,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              const SizedBox(height: 8),

              CircleAvatar(
                radius: 45,
                backgroundColor: Colors.blue.shade100,
                child: const Icon(
                  Icons.person,
                  size: 50,
                  color: Colors.blue,
                ),
              ),

              const SizedBox(height: 8),

              isEditing ? TextField(
                controller: nameController,
                style: const TextStyle(fontSize: 15),
                decoration: const InputDecoration(
                  labelText: "Name",
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  border: OutlineInputBorder(),
                ),
              )
                  : Text(
                nameController.text,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              isEditing ? TextField(
                controller: emailController,
                style: const TextStyle(fontSize: 15),
                decoration: const InputDecoration(
                  labelText: "Email",
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  border: OutlineInputBorder(),
                ),
              )
                  : Text(
                emailController.text,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 15),

              Container(
                padding: const EdgeInsets.all(15),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.15),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    ProfileTile(
                      icon: Icons.phone,
                      title: "Phone",
                      controller: phoneController,
                      isEditing: isEditing,
                    ),

                    const Divider(),

                    ProfileTile(
                      icon: Icons.location_on,
                      title: "Location",
                      controller: locationController,
                      isEditing: isEditing,
                    ),

                    const Divider(),

                    ProfileTile(
                      icon: Icons.school,
                      title: "Education",
                      controller: educationController,
                      isEditing: isEditing,
                    ),

                    const Divider(),

                    ProfileTile(
                      icon: Icons.code,
                      title: "Skills",
                      controller: skillsController,
                      isEditing: isEditing,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                height: 48 ,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isEditing ? Colors.green : Colors.blue,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),

                  onPressed: () {
                    setState(() {
                      isEditing = !isEditing;
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          isEditing ? "Edit Mode Enabled" : "Profile Saved",
                        ),
                      ),
                    );
                  },

                  child: Text(
                    isEditing ? "Save Profile" : "Edit Profile",
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              if (!isEditing)
                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),

                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LoginPage(),
                        ),
                            (route) => false,
                      );
                    },

                    child: const Text(
                      "Logout",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final TextEditingController controller;
  final bool isEditing;

  const ProfileTile({
    super.key,
    required this.icon,
    required this.title,
    required this.controller,
    required this.isEditing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.blue.shade50,
        child: Icon(
          icon,
          color: Colors.blue,
        ),
      ),

      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),

      subtitle: isEditing
          ? TextField(
        controller: controller,
        style: const TextStyle(fontSize: 14),
        decoration: const InputDecoration(
          isDense: true,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 10,
          ),
          border: OutlineInputBorder(),
        ),
      )
          : Text(controller.text),
    );
  }
}