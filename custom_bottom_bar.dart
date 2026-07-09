import 'package:flutter/material.dart';

class CustomBottomBar extends StatelessWidget {

  final int currentIndex;

  const CustomBottomBar({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {

    return BottomNavigationBar(

      type: BottomNavigationBarType.fixed,

      currentIndex: currentIndex,

      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.grey,

      onTap: (index) {

        if (index == currentIndex) return;

        switch (index) {

          case 0:
            Navigator.pushReplacementNamed(context, '/home');
            break;

          case 1:
            Navigator.pushReplacementNamed(context, '/profile');
            break;

          case 2:
            Navigator.pushReplacementNamed(context, '/settings');
            break;

          case 3:
            Navigator.pushReplacementNamed(context, '/features');
            break;
        }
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
    );
  }
}