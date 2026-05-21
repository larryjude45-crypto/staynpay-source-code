import 'package:flutter/material.dart';
import 'homescreen.dart';
import 'mybookingscreen.dart';
import 'messagescreen.dart';
import 'loginscreen.dart';
import 'personalinfo.dart';
import 'securityscreen.dart';
import 'notificationscreen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  String firstName = "Brooklyn";
  String lastName = "Simmons";

  @override
  Widget build(BuildContext context) {

    final List<Map<String, dynamic>> menuItems = [
      {
        'icon': Icons.security_outlined,
        'title': 'Security',
      },
      {
        'icon': Icons.notifications_none_outlined,
        'title': 'Notification',
      },
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [

            /// HEADER
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),

              child: Text(
                'Profile',

                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            /// PROFILE INFO
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),

              child: Row(
                children: [

                  const CircleAvatar(
                    radius: 30,

                    backgroundImage: NetworkImage(
                      'https://i.pravatar.cc/150?img=12',
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        /// UPDATED NAME
                        Text(
                          '$firstName $lastName',

                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        const Text(
                          'Bolinao, Pangasinan',

                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// EDIT BUTTON
                  GestureDetector(
                    onTap: () async {

                      final result = await Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) => PersonalInfoScreen(
                            firstName: firstName,
                            lastName: lastName,
                          ),
                        ),
                      );

                      /// UPDATE NAME
                      if (result != null) {
                        setState(() {

                          firstName = result["firstName"];
                          lastName = result["lastName"];

                        });
                      }
                    },

                    child: Container(
                      padding: const EdgeInsets.all(8),

                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey.shade300,
                        ),

                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: const Icon(
                        Icons.edit_outlined,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// SETTING TITLE
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),

              child: Align(
                alignment: Alignment.centerLeft,

                child: Text(
                  'Setting',

                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// MENU LIST
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),

                itemCount: menuItems.length,

                separatorBuilder: (_, __) => Divider(
                  color: Colors.grey.shade300,
                  height: 1,
                ),

                itemBuilder: (context, index) {
                  return ListTile(
                    contentPadding: EdgeInsets.zero,

                    leading: Icon(
                      menuItems[index]['icon'],
                      color: Colors.black87,
                    ),

                    title: Text(
                      menuItems[index]['title'],

                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Colors.grey,
                    ),

                    onTap: () {

                      /// SECURITY SCREEN
                      if (menuItems[index]['title'] == 'Security') {
                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (context) =>
                                const SecurityScreen(),
                          ),
                        );
                      }

                      /// NOTIFICATION SCREEN
                      else if (menuItems[index]['title'] ==
                          'Notification') {
                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (context) =>
                                const NotificationScreen(),
                          ),
                        );
                      }
                    },
                  );
                },
              ),
            ),

            /// LOGOUT BUTTON
            Padding(
              padding: const EdgeInsets.only(bottom: 20),

              child: TextButton(
                onPressed: () {

                  showModalBottomSheet(
                    context: context,
                    backgroundColor: Colors.transparent,

                    builder: (context) {
                      return Container(
                        padding: const EdgeInsets.all(25),

                        decoration: const BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30),
                            topRight: Radius.circular(30),
                          ),
                        ),

                        child: Column(
                          mainAxisSize: MainAxisSize.min,

                          children: [

                            /// ICON
                            Container(
                              height: 90,
                              width: 90,

                              decoration: BoxDecoration(
                                shape: BoxShape.circle,

                                border: Border.all(
                                  color: Colors.red,
                                  width: 3,
                                ),
                              ),

                              child: const Center(
                                child: Icon(
                                  Icons.question_mark,
                                  color: Colors.red,
                                  size: 50,
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            /// TITLE
                            const Text(
                              "Are You Sure?",

                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            /// SUBTITLE
                            const Text(
                              "Do you want to log out ?",

                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey,
                              ),
                            ),

                            const SizedBox(height: 30),

                            /// BUTTONS
                            Row(
                              children: [

                                /// LOGOUT BUTTON
                                Expanded(
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                      padding:
                                          const EdgeInsets.symmetric(
                                        vertical: 15,
                                      ),

                                      side: const BorderSide(
                                        color: Colors.red,
                                      ),

                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(12),
                                      ),
                                    ),

                                    onPressed: () {
                                      Navigator.pushAndRemoveUntil(
                                        context,

                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const LoginScreen(),
                                        ),

                                        (route) => false,
                                      );
                                    },

                                    child: const Text(
                                      "Log Out",

                                      style: TextStyle(
                                        color: Colors.red,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 15),

                                /// CANCEL BUTTON
                                Expanded(
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue,

                                      padding:
                                          const EdgeInsets.symmetric(
                                        vertical: 15,
                                      ),

                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(12),
                                      ),
                                    ),

                                    onPressed: () {
                                      Navigator.pop(context);
                                    },

                                    child: const Text(
                                      "Cancel",

                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },

                child: const Text(
                  'Logout',

                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      /// BOTTOM NAVIGATION BAR
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,

        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,

        type: BottomNavigationBarType.fixed,

        onTap: (index) {

          /// HOME
          if (index == 0) {
            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (context) => const HomeScreen(),
              ),
            );
          }

          /// MY BOOKING
          else if (index == 1) {
            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (context) =>
                    const MyBookingScreen(bookings: [],),
              ),
            );
          }

          /// MESSAGE
          else if (index == 2) {
            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (context) =>
                    const MessageScreen(),
              ),
            );
          }
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.book_outlined),
            label: 'My Booking',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.message_outlined),
            label: 'Message',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}