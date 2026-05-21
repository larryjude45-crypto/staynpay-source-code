import 'package:flutter/material.dart';
import 'campdetailscreen.dart';
import 'homescreen.dart'; // IMPORT HOME SCREEN

class CampsiteScreen extends StatelessWidget {
  const CampsiteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> camps = [
      {
        "title": "ST1",
        "price": "1,300",
        "image": "assets/camp1.png",
        "rating": null
      },
      {
        "title": "BR345",
        "price": "1,500",
        "image": "assets/camp2.png",
        "rating": 4.5
      },
      {
        "title": "RC567",
        "price": "1,300",
        "image": "assets/camp3.png",
        "rating": null
      },
      {
        "title": "AB789",
        "price": "1,500",
        "image": "assets/camp4.png",
        "rating": null
      },
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],

      /// AppBar
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),

          /// NAVIGATE TO HOME SCREEN
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const HomeScreen(),
              ),
            );
          },
        ),
        centerTitle: true,
        title: const Text(
          "Campsite",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      /// Grid Camps
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: camps.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: .85,
          ),
          itemBuilder: (context, index) {
            final camp = camps[index];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        CampDetailScreen(camp: camp),
                  ),
                );
              },

              child: Stack(
                children: [

                  /// IMAGE
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.asset(
                      camp["image"],
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),

                  /// FAVORITE
                  const Positioned(
                    top: 10,
                    right: 10,
                    child: CircleAvatar(
                      radius: 14,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.favorite,
                        color: Colors.red,
                        size: 16,
                      ),
                    ),
                  ),

                  /// TITLE
                  Positioned(
                    left: 12,
                    bottom: 48,
                    child: Text(
                      camp["title"],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),

                  /// PRICE BAR
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(.45),
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(18),
                          bottomRight: Radius.circular(18),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [

                          /// PRICE
                          Row(
                            children: [
                              const Icon(
                                Icons.attach_money,
                                color: Colors.white,
                                size: 16,
                              ),
                              Text(
                                camp["price"],
                                style: const TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),

                          /// RATING
                          if (camp["rating"] != null)
                            Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  color: Colors.orange,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  camp["rating"].toString(),
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),

      /// Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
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
    );
  }
}