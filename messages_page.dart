import 'package:flutter/material.dart';
import 'custom_bottom_bar.dart';

class MessagesPage extends StatefulWidget {
  const MessagesPage({super.key});

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {

  List<Map<String, dynamic>> messages = [
    {
      "name": "Rahul Sharma",
      "message": "Hey, your project looks amazing!",
      "time": "2 min ago",
      "chat": [
        {
          "text": "Hey, your project looks  amazing! ",
          "isMe": false,
        },
      ]
    },

    {
      "name": "Priya",
      "message": "Can you send me the Flutter notes?",
      "time": "10 min ago",
      "chat": [
        {
          "text": "Can you send notes?",
          "isMe": false,
        },
      ]
    },

    {
      "name": "Aman",
      "message": "Meeting is scheduled at 5 PM today.",
      "time": "30 min ago",
      "chat": [
        {
          "text": "Meeting at 5 PM",
          "isMe": false,
        },
      ]
    },
  ];

  List<Map<String, dynamic>> archivedMessages = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      appBar: AppBar(
        title: const Text("Messages"),
        backgroundColor: Colors.blue,
        elevation: 0,
        actions: [

          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: MessageSearchDelegate(
                  messages,
                      (data) {
                    openChatBottomSheet(context, data);
                  },
                ),
              );
            },
          ),

          IconButton(
            icon: const Icon(Icons.archive),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text("Archived Chats"),
                    content: SizedBox(
                      width: double.maxFinite,
                      child: archivedMessages.isEmpty
                          ? const Text("No Archived Chats")
                          : ListView.builder(
                        shrinkWrap: true,
                        itemCount: archivedMessages.length,
                        itemBuilder: (context, index) {
                          final data = archivedMessages[index];
                          return ListTile(
                            title: Text(data["name"]),
                            subtitle: Text(data["message"]),
                            trailing: Text(data["time"]),
                          );
                        },
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Close"),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),

      body: messages.isEmpty ? const Center(
        child: Text(
          "No Messages Available",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      )

          : ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: messages.length,
        itemBuilder: (context, index) {
          final data = messages[index];
          return Padding(padding: const EdgeInsets.only(bottom: 15),

            child: Dismissible(
              key: Key(data["name"]),
              direction: DismissDirection.horizontal,
              background: Container(
                padding: const EdgeInsets.only(left: 20),
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: const Icon(
                  Icons.archive,
                  color: Colors.white,
                  size: 30,
                ),
              ),

              secondaryBackground: Container(
                padding: const EdgeInsets.only(right: 20),
                alignment: Alignment.centerRight,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: const Icon(
                  Icons.delete,
                  color: Colors.white,
                  size: 30,
                ),
              ),

              confirmDismiss: (direction) async {
                return true;
              },

              onDismissed: (direction) {
                if (direction == DismissDirection.startToEnd) {
                  setState(() {
                    archivedMessages.add(data);
                    messages.removeAt(index);
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Chat Archived")),
                  );
                } else if (direction == DismissDirection.endToStart) {
                  setState(() {
                    messages.removeAt(index);
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Chat Deleted")),
                  );
                }
              },

              child: GestureDetector(
                onTap: () {
                  openChatBottomSheet(
                    context,
                    data,
                  );
                },

                child: messageTile(
                  name: data["name"],
                  message: data["message"],
                  time: data["time"],
                ),
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,

        onPressed: () {
          showCreateMessageBottomSheet(context);
        },

        child: const Icon(
          Icons.chat,
          color: Colors.white,
        ),
      ),

      bottomNavigationBar: const CustomBottomBar(
        currentIndex: 0,
      ),
    );
  }
  void showCreateMessageBottomSheet(BuildContext context) {

    TextEditingController nameController = TextEditingController();
    TextEditingController messageController = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,


      backgroundColor: Colors.transparent,
      builder: (context) {

        return Padding(

          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),

          child: Container(
            height: 500,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(30),
              ),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 50,
                    height: 5,

                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),

                const SizedBox(height: 25),
                const Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Color(0xffE8F1FF),

                      child: Icon(
                        Icons.chat,
                        color: Colors.blue,
                        size: 28,
                      ),
                    ),

                    SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "New Conversation",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 4),
                        Text(
                          "Start chatting instantly",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 30),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    hintText: "Enter Name",
                    prefixIcon: const Icon(Icons.person),
                    filled: true,
                    fillColor: const Color(0xffF5F7FB),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  height: 120,
                  child: TextField(
                    controller: messageController,
                    maxLines: null,
                    decoration: InputDecoration(
                      hintText: "Type your message...",
                      alignLabelWithHint: true,
                      filled: true,
                      fillColor: const Color(0xffF5F7FB),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),

                    onPressed: () {

                      if (nameController.text.isNotEmpty &&
                          messageController.text.isNotEmpty) {

                        setState(() {
                          messages.insert(0, {
                            "name": nameController.text,
                            "message": messageController.text,
                            "time": "Now",
                            "chat": [

                              {
                                "text": messageController.text,
                                "isMe": true,
                              }
                            ]
                          });
                        });

                        Navigator.pop(context);
                      }
                    },

                    child: const Row(
                      mainAxisAlignment:MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.send,
                          color: Colors.white,
                        ),

                        SizedBox(width: 10),
                        Text(
                          "Send Message",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void openChatBottomSheet(BuildContext context, Map<String, dynamic> data,) {

    TextEditingController controller = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xff0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(30),
        ),
      ),

      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SizedBox(

              height: MediaQuery.of(context).size.height * 0.85,
              child: Column(
                children: [
                  const SizedBox(height: 15),
                  Container(
                    width: 50,
                    height: 5,

                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                    ),

                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 25,
                          backgroundColor: Colors.blue,

                          child: Text(
                            data["name"][0],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(width: 15),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Text(
                              data["name"],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 4),

                            const Text(
                              "Online",
                              style: TextStyle(
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(20),
                      itemCount: data["chat"].length,
                      itemBuilder: (context, index) {

                        final msg =
                        data["chat"][index];
                        return Align(

                          alignment: msg["isMe"] ? Alignment.centerRight : Alignment.centerLeft,

                          child: Container(
                            margin: const EdgeInsets.only(
                              bottom: 12,
                            ),

                            padding:
                            const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),

                            decoration: BoxDecoration(
                              color: msg["isMe"] ? Colors.blue : Colors.grey.shade800,
                              borderRadius:
                              BorderRadius.circular(20),
                            ),

                            child: Text(
                              msg["text"],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.only(
                      left: 15,
                      right: 15,
                      bottom:
                      MediaQuery.of(context).viewInsets.bottom + 50,
                    ),

                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                            ),

                            decoration: BoxDecoration(
                              color: Colors.grey.shade900,
                              borderRadius: BorderRadius.circular(30),
                            ),

                            child: TextField(
                              controller: controller,
                              style: const TextStyle(color: Colors.white,
                              ),

                              decoration:
                              const InputDecoration(
                                hintText: "Type a message...",
                                hintStyle: TextStyle(
                                  color: Colors.grey,
                                ),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),
                        CircleAvatar(
                          radius: 25,
                          backgroundColor: Colors.blue,

                          child: IconButton(
                            onPressed: () {
                              if (controller.text.trim().isNotEmpty) {
                                setModalState(() {
                                  data["chat"].add({
                                    "text": controller.text,
                                    "isMe": true,
                                  });

                                  data["message"] = controller.text;
                                  data["time"] = "Now";
                                });

                                setState(() {});
                                controller.clear();
                              }
                            },

                            icon: const Icon(
                              Icons.send,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget messageTile({
    required String name,
    required String message,
    required String time,
  }) {

    return Container(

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

      child: Row(

        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor:
            Colors.green.withValues(alpha: 0.2),

            child: const Icon(
              Icons.person,
              color: Colors.green,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 5),
                Text(
                  message,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                time,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 10),
              Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class MessageSearchDelegate extends SearchDelegate {
   final List<Map<String, dynamic>> messages;
   final Function(Map<String, dynamic>) onChatSelected;

  MessageSearchDelegate(this.messages, this.onChatSelected);

  @override
  ThemeData appBarTheme(BuildContext context) {
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        hintStyle: TextStyle(color: Colors.grey),
      ),
      textTheme: const TextTheme(
        titleLarge: TextStyle(color: Colors.black),
      ),
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = "";
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }
  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.isEmpty) {
      return Container(
        color:  Colors.white,
      );
    }

    final results = messages.where((msg) {
      return msg["name"]
          .toString()
          .toLowerCase()
          .contains(query.toLowerCase());
    }).toList();

    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: results.length,
        itemBuilder: (context, index) {
          final data = results[index];

          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue,
              child: Text(
                data["name"][0],
                style: const TextStyle(color: Colors.black),
              ),
            ),
            title: Text(
              data["name"],
              style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w500,),
            ),
            subtitle: Text(
              data["message"],
              style: const TextStyle(color: Colors.grey),
            ),
            trailing: Text(
              data["time"],
              style: const TextStyle(color: Colors.grey),
            ),
            onTap: () {
              close(context, null);
              onChatSelected(data);
            },
          );
        },
      ),
    );
  }
  @override
  Widget buildResults(BuildContext context) {
    return buildSuggestions(context);
  }
 }