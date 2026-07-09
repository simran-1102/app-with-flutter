import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool darkMode = false;
  bool notifications = true;
  bool privacy = true;
  bool language = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkMode ? Colors.black : Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: darkMode ? Colors.black : Colors.blue,
        title: const Text("Settings"),
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            SettingsTile(
              darkMode: darkMode,
              icon: Icons.dark_mode,
              title: "Dark Mode",
              subtitle: "Change app appearance",
              value: darkMode,
              onChanged: (value) {
                setState(() {
                  darkMode = value;
                });
              },
            ),

            const SizedBox(height: 15),

            SettingsTile(
              darkMode: darkMode,
              icon: Icons.notifications,
              title: "Notifications",
              subtitle: notifications ? "Enabled" : "Disabled",
              value: notifications,
              onChanged: (value) {
                setState(() {
                  notifications = value;
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      value ? "Notifications ON" : "Notifications OFF",
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 15),

            SettingsTile(
              darkMode: darkMode,
              icon: Icons.lock,
              title: "Privacy",
              subtitle: privacy ? "Protected" : "Not Protected",
              value: privacy,
              onChanged: (value) {
                setState(() {
                  privacy = value;
                });
              },
            ),

            const SizedBox(height: 15),

            SettingsTile(
              darkMode: darkMode,
              icon: Icons.language,
              title: "Language",
              subtitle: language ? "Hindi" : "English",
              value: language,
              onChanged: (value) {
                setState(() {
                  language = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsTile extends StatelessWidget {
  final bool darkMode;
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final Function(bool) onChanged;

  const SettingsTile({
    super.key,
    required this.darkMode,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: darkMode ? Colors.grey.shade900 : Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            spreadRadius: 1,
          )
        ],
      ),

      child: Row(
        children: [

          CircleAvatar(
            backgroundColor: darkMode ? Colors.grey.shade800 : Colors.blue.shade100,
            child: Icon(
              icon,
              color: darkMode ? Colors.white : Colors.blue,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: darkMode ? Colors.white : Colors.black,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  subtitle,
                  style: TextStyle(
                    color: darkMode ? Colors.white70 : Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: Colors.green,
          ),
        ],
      ),
    );
  }
}
