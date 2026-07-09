import 'package:flutter/material.dart';
import 'custom_bottom_bar.dart';

class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({super.key});

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  String searchText = "";
  String selectedFilter = "All";

  final List<Map<String, dynamic>> analyticsData = [
    {
      "title": "Total Users",
      "value": "12,540",
      "category": "Users",
      "color": Colors.blue,
      "icon": Icons.people,
    },
    {
      "title": "App Downloads",
      "value": "8,920",
      "category": "Downloads",
      "color": Colors.green,
      "icon": Icons.download,
    },
    {
      "title": "Revenue",
      "value": "\$24,500",
      "category": "Revenue",
      "color": Colors.orange,
      "icon": Icons.attach_money,
    },
    {
      "title": "Active Sessions",
      "value": "1,245",
      "category": "Sessions",
      "color": Colors.purple,
      "icon": Icons.bar_chart,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredData = analyticsData.where((item) {

      bool matchesSearch = item["title"].toString().toLowerCase().contains(searchText.toLowerCase());

      bool matchesFilter = selectedFilter == "All" || item["category"] == selectedFilter;

      return matchesSearch && matchesFilter;

    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        title: const Text("Analytics"),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),

            child: TextField(
              decoration: InputDecoration(
                hintText: "Search Analytics",
                prefixIcon: const Icon(Icons.search),

                filled: true,
                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),

              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),
          ),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,

            child: Row(
              children: [
                const SizedBox(width: 20),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedFilter == "All" ? Colors.blue : Colors.white,
                  ),

                  onPressed: () {
                    setState(() {
                      selectedFilter = "All";
                    });
                  },

                  child: Text(
                    "All",
                    style: TextStyle(
                      color: selectedFilter == "All" ? Colors.white : Colors.black,
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedFilter == "Users" ? Colors.blue : Colors.white,
                  ),

                  onPressed: () {
                    setState(() {
                      selectedFilter = "Users";
                    });
                  },

                  child: Text(
                    "Users",
                    style: TextStyle(
                      color: selectedFilter == "Users" ? Colors.white : Colors.black,
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedFilter == "Downloads" ? Colors.blue : Colors.white,
                  ),

                  onPressed: () {
                    setState(() {
                      selectedFilter = "Downloads";
                    });
                  },

                  child: Text(
                    "Downloads",
                    style: TextStyle(
                      color: selectedFilter == "Downloads" ? Colors.white : Colors.black,
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedFilter == "Revenue" ? Colors.blue : Colors.white,
                  ),

                  onPressed: () {
                    setState(() {
                      selectedFilter = "Revenue";
                    });
                  },

                  child: Text(
                    "Revenue",
                    style: TextStyle(
                      color: selectedFilter == "Revenue" ? Colors.white : Colors.black,
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedFilter == "Sessions" ? Colors.blue : Colors.white,
                  ),

                  onPressed: () {
                    setState(() {
                      selectedFilter = "Sessions";
                    });
                  },

                  child: Text(
                    "Sessions",
                    style: TextStyle(
                      color: selectedFilter == "Sessions" ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),


          const SizedBox(height: 15),


          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),

              itemCount: filteredData.length,

              itemBuilder: (context, index) {
                final item = filteredData[index];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 20),

                  child: analyticsCard(
                    context: context,
                    title: item["title"],
                    value: item["value"],
                    color: item["color"],
                    icon: item["icon"],
                  ),
                );
              },
            ),
          ),
        ],
      ),

      bottomNavigationBar: const CustomBottomBar(
        currentIndex: 0,
      ),
    );
  }

  Widget analyticsCard({
    required BuildContext context,
    required String title,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),

      onTap: () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(title),

            content: Text(
              getAnalyticsDetails(title),
            ),

            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Close"),
              ),
            ],
          ),
        );
      },

      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),

          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.15),
              blurRadius: 10,
              spreadRadius: 1,
            ),
          ],
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  value,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),

            CircleAvatar(
              radius: 30,
              backgroundColor: color.withValues(alpha: 0.2),

              child: Icon(
                icon,
                color: color,
                size: 30,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String getAnalyticsDetails(String title) {
    switch (title) {
      case "Total Users":
        return '''
          Total Users: 12,540

           New Users Today: 125
           Active Users: 8,900
           Inactive Users: 3,640

           Growth Rate: +12%
           ''';

        case "App Downloads":
        return '''
          Total Downloads: 8,920

           Android: 5,200
           iOS: 3,100
           Web: 620

           This Month: +450
           ''';

          case "Revenue":
          return '''
         Revenue: \$24,500

          Today: \$1,200
           This Week: \$5,800
           This Month: \$24,500

            Top Product:
            Premium Plan
            ''';

         case "Active Sessions":
           return '''
           Current Sessions: 1,245

             Users Online: 320
             Peak Today: 1,500
             Average Duration: 18 min
             ''';

             default:
        return 'No details available.';
    }
  }
}