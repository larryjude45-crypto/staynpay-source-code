import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'campsitescreen.dart';
import 'villascreen.dart';
import 'mybookingscreen.dart';
import 'messagescreen.dart';
import 'profilescreen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  /// OPEN GOOGLE MAPS
  Future<void> _openMap() async {
    final Uri url = Uri.parse(
      "https://www.google.com/maps/search/?api=1&query=Casa+Carolina+Beach+Resort+Bolinao+Pangasinan",
    );

    if (await canLaunchUrl(url)) {
      await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    } else {
      throw "Could not open the map";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F3F3),

      /// BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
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

          /// PROFILE
          else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    const ProfileScreen(),
              ),
            );
          }
        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.book_online),
            label: "My Booking",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: "Message",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
          ),

          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                const SizedBox(height: 10),

                /// HEADER
                Row(
                  children: [

                    const CircleAvatar(
                      radius: 25,

                      backgroundImage:
                      AssetImage(
                        "assets/images/profile.jpg",
                      ),
                    ),

                    const SizedBox(width: 12),

                    Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: const [

                        Text(
                          "Matr Kohler",

                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 3),

                        Row(
                          children: [

                            Icon(
                              Icons.location_on,
                              size: 16,
                              color: Colors.grey,
                            ),

                            SizedBox(width: 4),

                            Text(
                              "Bolinao , Pangasinan",

                              style: TextStyle(
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const Spacer(),

                    Container(
                      padding: const EdgeInsets.all(10),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                        BorderRadius.circular(12),
                      ),

                      child: const Icon(
                        Icons.notifications_none,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                /// MOST POPULAR
                const Center(
                  child: Text(
                    "Most Popular",

                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  children: const [

                    Expanded(
                      child: VillaCard(
                        image: "assets/villa1.png",
                        title: "V123",
                        price: "1,300",
                        rating: "4.5",
                      ),
                    ),

                    SizedBox(width: 15),

                    Expanded(
                      child: VillaCard(
                        image: "assets/villa2.png",
                        title: "RM345",
                        price: "1,500",
                        rating: "4.5",
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                /// RECOMMENDED
                const Center(
                  child: Text(
                    "Recommended for you",

                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                /// FILTER BUTTONS
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [

                    GestureDetector(
                      onTap: () {

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                            const VillasScreen(),
                          ),
                        );
                      },

                      child: const FilterButton(
                        title: "Villas",
                      ),
                    ),

                    const SizedBox(width: 10),

                    GestureDetector(
                      onTap: () {

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                            const CampsiteScreen(),
                          ),
                        );
                      },

                      child: const FilterButton(
                        title: "Campsite",
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                /// OPEN MAP
                Center(
                  child: GestureDetector(
                    onTap: _openMap,

                    child: const Text(
                      "Open Map",

                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                /// MAP IMAGE
                GestureDetector(
                  onTap: _openMap,

                  child: Container(
                    height: 250,
                    width: double.infinity,

                    decoration: BoxDecoration(
                      borderRadius:
                      BorderRadius.circular(15),

                      image: const DecorationImage(
                        image: AssetImage(
                          "assets/map.png",
                        ),

                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// VILLA CARD
class VillaCard extends StatelessWidget {

  final String image;
  final String title;
  final String price;
  final String rating;

  const VillaCard({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      height: 200,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),

        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
        ),
      ),

      child: Container(
        padding: const EdgeInsets.all(12),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),

          gradient: const LinearGradient(
            colors: [
              Colors.black54,
              Colors.transparent,
            ],

            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            const Spacer(),

            Text(
              title,

              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 5),

            Row(
              children: [

                Text(
                  price,

                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),

                const Spacer(),

                const Icon(
                  Icons.star,
                  color: Colors.yellow,
                  size: 16,
                ),

                Text(
                  rating,

                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// FILTER BUTTON
class FilterButton extends StatelessWidget {

  final String title;

  const FilterButton({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 8,
      ),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),

        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),

      child: Text(
        title,

        style: const TextStyle(
          color: Colors.grey,
        ),
      ),
    );
  }
}