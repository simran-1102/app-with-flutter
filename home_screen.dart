import 'package:flutter/material.dart';
import 'login_page.dart';
import 'profile_page.dart';
import 'features_page.dart';
import 'settings_page.dart';
import 'alerts_page.dart';
import 'analytics_page.dart';
import 'messages_page.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int currentIndex = 0;
  final List<Widget> pages = [
    const HomePageContent(),
    const ProfilePage(),
    const SettingsPage(),
    const FeaturesPage(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF5F7FB),

      appBar: currentIndex == 0
          ? AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        title: const Text(
          "Dashboard",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      )
          : null,

      drawer: currentIndex == 0
          ? Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.blue,
              ),

              accountName: const Text("NAME",),

              accountEmail: const Text("email@gmail.com",),

              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,

                child: Icon(
                  Icons.person,
                  size: 40,
                  color: Colors.blue,
                ),
              ),
            ),


            ListTile(
              leading: const Icon(Icons.analytics),
              title: const Text("Analytics"),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AnalyticsPage(),
                  ),
                );
              },
            ),

            ListTile(

              leading: const Icon(Icons.notifications),
              title: const Text("Alerts"),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AlertsPage(),
                  ),
                );
              },
            ),

            ListTile(

              leading: const Icon(Icons.message),
              title: const Text("Messages"),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MessagesPage(),
                  ),
                );
              },
            ),

            const Spacer(),
            const Divider(),
            ListTile(

              leading: const Icon(
                Icons.logout,
                color: Colors.red,
              ),

              title: const Text(
                "Logout",

                style: TextStyle(
                  color: Colors.red,
                ),
              ),

              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LoginPage(),
                  ),

                      (route) => false,
                );
              },
            ),
          ],
        ),
      )
          : null,

      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,

        onTap: (index) {
          setState(() {currentIndex = index;
          });
        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.featured_play_list),
            label: "Features",
          ),
        ],
      ),
    );
  }
}

class HomePageContent extends StatefulWidget {
  const HomePageContent({super.key});

  @override
  State<HomePageContent> createState() => _HomePageContentState();
}

class _HomePageContentState extends State<HomePageContent> {

            int alertCount = 4;
            int analyticsCount = 1;
            int messageCount = 2;

  String searchText = "";

  @override
  Widget build(BuildContext context) {

    return SafeArea(

      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          "Warm Greetings 👋",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          "Welcome Home",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),

                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.white,

                      child: const Icon(
                        Icons.person,
                        color: Colors.blue,
                        size: 30,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  height: 50,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: TextField(

                    onChanged: (value) {
                      setState(() {
                        searchText = value;
                      });
                    },

                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: "Search here...",
                      icon: Icon(Icons.search),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),

            child: Align(
              alignment: Alignment.centerLeft,

              child: Text(
                "Quick Actions",

                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 15),

          Expanded(

            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),

              child: GridView.count(

                crossAxisCount: 3,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,

                children: [

                  DashboardCard(
                    icon: Icons.notifications,
                    title: "Alerts",
                    color: Colors.orange,
                    count: alertCount.toString(),

                    highlighted: searchText.isNotEmpty && "Alerts".toLowerCase().contains(searchText.toLowerCase()),

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) => const AlertsPage(),
                        ),
                      );
                    },
                  ),

                  DashboardCard(
                    icon: Icons.analytics,
                    title: "Analytics",
                    color: Colors.purple,
                    count: analyticsCount.toString(),

                    highlighted: searchText.isNotEmpty && "Analytics".toLowerCase().contains(searchText.toLowerCase()),

                    onTap: () {

                      Navigator.push(
                        context,

                        MaterialPageRoute(builder: (context) => const AnalyticsPage(),
                        ),
                      );
                    },
                  ),

                  DashboardCard(
                    icon: Icons.chat,
                    title: "Messages",
                    color: Colors.green,
                    count: messageCount.toString(),

                    highlighted: searchText.isNotEmpty && "Messages".toLowerCase().contains(searchText.toLowerCase()),

                    onTap: () {

                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) => const MessagesPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DashboardCard extends StatelessWidget {
   final IconData icon;
   final String title;
   final Color color;
   final String count;
   final VoidCallback onTap;
   final bool highlighted;

  const DashboardCard({
    super.key,
    required this.icon,
    required this.title,
    required this.color,
    required this.count,
    required this.onTap,
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

        child: AnimatedScale(scale: highlighted ? 1.12 : 1.0, duration: const Duration(milliseconds: 300),

      child: AnimatedContainer(duration: const Duration(milliseconds: 300),

        decoration: BoxDecoration(color: highlighted ? Colors.blue.shade50 : Colors.white,

          borderRadius: BorderRadius.circular(22),

          border: highlighted ? Border.all(color: Colors.blue, width: 3,) : null,

          boxShadow: [
            BoxShadow(color: highlighted ? Colors.blue.withValues(alpha: 0.3) : Colors.grey.withValues(alpha: 0.15),
              blurRadius: highlighted ? 20 : 10,
              spreadRadius: highlighted ? 4 : 2,
            ),
          ],
        ),

        child: Column(mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),

                  child: Icon(
                    icon,
                    size: 28,
                    color: color,
                  ),
                ),

                Positioned(
                  top: -2,
                  right: -2,

                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),

                    child: Text(
                      count,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
        ),
    );
  }
}
