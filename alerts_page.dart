import 'package:flutter/material.dart';
import 'custom_bottom_bar.dart';

class AlertsPage extends StatefulWidget {
  const AlertsPage({super.key});

  @override
  State<AlertsPage> createState() => _AlertsPageState();
}

class _AlertsPageState extends State<AlertsPage> {
  final TextEditingController searchController = TextEditingController();

  List<Map<String, dynamic>> alerts = [
    {
      "title": "Security Alert",
      "subtitle": "Your account password was updated.",
      "icon": Icons.security,
      "color": Colors.red,
      "time": "2 min ago",
      "category" : "Today",
      "isImportant": false,
      "read": false,
      "details":
      "Password changed successfully.\n\nDevice: Android\nLocation: Delhi\nStatus: Successful"
    },
    {
      "title": "New Feature",
      "subtitle": "Dark mode feature added successfully.",
      "icon": Icons.new_releases,
      "color": Colors.orange,
      "time": "1 hour ago",
      "category":"Today",
      "isImportant": false,
      "read": false,
      "details":
      "Dark Mode is now available in Settings.\n\nTry it for a better viewing experience."
    },
    {
      "title": "Update Available",
      "subtitle": "Version 2.0 is ready to install.",
      "icon": Icons.system_update,
      "color": Colors.blue,
      "time": "Yesterday",
      "category":"Yesterday",
      "isImportant":false,
      "read": false,
      "details":
      "Version 2.0 includes performance improvements and bug fixes."
    },
    {
      "title": "Reminder",
      "subtitle": "Team meeting scheduled at 5 PM.",
      "icon": Icons.notifications_active,
      "color": Colors.green,
      "time": "Today",
      "category": "Today",
      "isImportant": false,
      "read": false,
      "details":
      "Meeting Room: Conference Hall\nTime: 5 PM\nAgenda: Weekly Project Review"
    },
  ];

  String searchText = "";
  String selectedFilter = "All";

  @override
  Widget build(BuildContext context) {
    final filteredAlerts = alerts.where((alert) {

      bool matchesSearch = alert["title"].toString().toLowerCase().contains(searchText.toLowerCase());
      bool matchesFilter;

      if (selectedFilter == "All") {
        matchesFilter = true;
      } else if (selectedFilter == "Important") {
        matchesFilter = alert["isImportant"] == true;
      } else {
        matchesFilter = alert["category"] == selectedFilter;
      }

      return matchesSearch && matchesFilter;

    }).toList();

    int unreadCount = alerts.where((alert) => alert["read"] == false).length;

    return Scaffold(backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        title: Text("Alerts ($unreadCount)"),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),

            child: TextField(
              controller: searchController,

              decoration: InputDecoration(
                hintText: "Search Alerts",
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
                    foregroundColor:
                    selectedFilter == "All" ? Colors.white : Colors.black,
                  ),
                  onPressed: () {
                    setState(() {
                      selectedFilter = "All";
                    });
                  },
                  child: const Text("All"),
                ),

                const SizedBox(width: 10),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedFilter == "Today" ? Colors.blue : Colors.white,
                    foregroundColor: selectedFilter == "Today" ? Colors.white : Colors.black,
                  ),
                  onPressed: () {
                    setState(() {
                      selectedFilter = "Today";
                    });
                  },
                  child: const Text("Today"),
                ),

                const SizedBox(width: 10),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedFilter == "Yesterday" ? Colors.blue : Colors.white,
                    foregroundColor: selectedFilter == "Yesterday" ? Colors.white : Colors.black,
                  ),
                  onPressed: () {
                    setState(() {
                      selectedFilter = "Yesterday";
                    });
                  },
                  child: const Text("Yesterday"),
                ),

                const SizedBox(width: 10),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedFilter == "Important" ? Colors.blue : Colors.white,
                    foregroundColor: selectedFilter == "Important" ? Colors.white : Colors.black,
                  ),
                  onPressed: () {
                    setState(() {
                      selectedFilter = "Important";
                    });
                  },
                  child: const Text("Important"),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),

              itemCount: filteredAlerts.length,

              itemBuilder: (context, index) {
                final alert = filteredAlerts[index];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 20),

                  child: Dismissible(
                    key: Key(alert["title"]),

                    direction: DismissDirection.endToStart,

                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),

                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: const Icon(
                        Icons.delete,
                        color: Colors.white,
                      ),
                    ),

                    onDismissed: (direction) {
                      setState(() {
                        alerts.remove(alert);
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content:
                          Text("${alert["title"]} deleted"),
                        ),
                      );
                    },

                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),

                      onLongPress: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return SafeArea(
                              child: Wrap(
                                children: [
                                  ListTile(
                                    leading: Icon(
                                      alert["isImportant"]
                                          ? Icons.star
                                          : Icons.star_border,
                                      color: Colors.amber,
                                    ),
                                    title: Text(
                                      alert["isImportant"]
                                          ? "Remove from Important"
                                          : "Mark as Important",
                                    ),
                                    onTap: () {
                                      Navigator.pop(context);

                                      setState(() {
                                        alert["isImportant"] =
                                        !alert["isImportant"];
                                      });

                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            alert["isImportant"]
                                                ? "Added to Important"
                                                : "Removed from Important",
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },

                      onTap: () {
                        setState(() {
                          alert["read"] = true;
                        });

                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: Text(alert["title"]),
                            content: Text(alert["details"]),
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
                        padding: const EdgeInsets.all(18),

                        decoration: BoxDecoration(
                          color: alert["read"] ? Colors.grey.shade100 : Colors.white,

                          borderRadius: BorderRadius.circular(20),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withValues(
                                  alpha: 0.15),
                              blurRadius: 10,
                              spreadRadius: 1,
                            ),
                          ],
                        ),

                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 28,

                              backgroundColor: (alert["color"] as Color).withValues(alpha: 0.2),

                              child: Icon(
                                alert["icon"],
                                color: alert["color"],
                              ),
                            ),

                            const SizedBox(width: 15),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                                    children: [
                                      Expanded(
                                        child: Text(
                                          alert["title"],

                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight:
                                            FontWeight.bold,

                                            color:
                                            alert["read"] ? Colors.grey : Colors.black,
                                          ),
                                        ),
                                      ),

                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (alert["isImportant"])
                                            const Padding(
                                              padding: EdgeInsets.only(right: 4),
                                              child: Icon(
                                                Icons.star,
                                                color: Colors.amber,
                                                size: 18,
                                              ),
                                            ),

                                          Text(
                                            alert["time"],
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 5),

                                  Text(
                                    alert["subtitle"],

                                    style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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
}