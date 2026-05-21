import 'package:flutter/material.dart';
import 'homescreen.dart';
import 'mybookingscreen.dart';
import 'profilescreen.dart';

class MessageScreen extends StatelessWidget {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        type: BottomNavigationBarType.fixed,

        selectedItemColor: const Color(0xFF2D5BFF),
        unselectedItemColor: Colors.grey,

        onTap: (index) {
          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const HomeScreen(),
              ),
            );
          }

          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const MyBookingScreen(bookings: [],),
              ),
            );
          }

          if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ProfileScreen(),
              ),
            );
          }
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            label: "MyBooking",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz),
            label: "Message",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 10,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              /// TOP BAR
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },

                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.black,
                    ),
                  ),

                  const Expanded(
                    child: Center(
                      child: Text(
                        "Message",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 48),
                ],
              ),

              const SizedBox(height: 20),

              /// SEARCH BAR
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                ),

                height: 55,

                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey.shade300,
                  ),

                  borderRadius: BorderRadius.circular(30),
                ),

                child: Row(
                  children: [
                    Icon(
                      Icons.search,
                      color: Colors.grey.shade500,
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Search...",
                          border: InputBorder.none,

                          hintStyle: TextStyle(
                            color: Colors.grey.shade400,
                          ),
                        ),
                      ),
                    ),

                    Container(
                      height: 25,
                      width: 1,
                      color: Colors.grey.shade300,
                    ),

                    const SizedBox(width: 12),

                    Icon(
                      Icons.tune,
                      color: Colors.grey.shade600,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              /// MESSAGE LIST
              Expanded(
                child: ListView(
                  children: const [
                    MessageTile(
                      image: "assets/profile1.jpg",
                      name: "Jhone Endure",
                      message: "Thank you! 😊",
                      time: "7:12 Am",
                      unread: "3",
                    ),

                    MessageTile(
                      image: "assets/profile2.jpg",
                      name: "Lorena Farrell",
                      message: "Yes! please take a order",
                      time: "9:28 Am",
                    ),

                    MessageTile(
                      image: "assets/profile3.jpg",
                      name: "Amos Hessel",
                      message: "I think this one is good",
                      time: "4:35 Pm",
                    ),

                    MessageTile(
                      image: "assets/profile4.jpg",
                      name: "Ollie Haley",
                      message: "Wow, this is really epic",
                      time: "8:12 Pm",
                    ),

                    MessageTile(
                      image: "assets/profile5.jpg",
                      name: "Traci Maggio",
                      message: "omg, this is amazing",
                      time: "10:22 Pm",
                    ),

                    MessageTile(
                      image: "assets/profile6.jpg",
                      name: "Mathew Konopelski",
                      message: "woohoooo",
                      time: "yesterday",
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
}

/// MESSAGE TILE
class MessageTile extends StatelessWidget {
  final String image;
  final String name;
  final String message;
  final String time;
  final String? unread;

  const MessageTile({
    super.key,
    required this.image,
    required this.name,
    required this.message,
    required this.time,
    this.unread,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),

      child: Row(
        children: [
          /// PROFILE IMAGE
          CircleAvatar(
            radius: 28,
            backgroundImage: AssetImage(image),
          ),

          const SizedBox(width: 15),

          /// MESSAGE INFO
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  name,

                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  message,

                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),

          /// TIME + UNREAD
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,

            children: [
              Text(
                time,

                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade400,
                ),
              ),

              const SizedBox(height: 8),

              unread != null
                  ? Container(
                      height: 22,
                      width: 22,

                      decoration: const BoxDecoration(
                        color: Color(0xFFFF3B6A),
                        shape: BoxShape.circle,
                      ),

                      child: Center(
                        child: Text(
                          unread!,

                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    )
                  : const SizedBox(),
            ],
          ),
        ],
      ),
    );
  }
}