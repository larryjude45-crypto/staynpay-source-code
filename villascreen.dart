import 'package:flutter/material.dart';
import 'villadetailscreen.dart'; // IMPORT DETAIL SCREEN

class VillasScreen extends StatelessWidget {
  const VillasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> camps = [
      {
        "title": "V123",
        "price": "1,300",
        "image": "assets/villa1.png",
        "rating": 4.6
      },
      {
        "title": "RM345",
        "price": "1,500",
        "image": "assets/villa2.png",
        "rating": 4.5
      },
      {
        "title": "SV567",
        "price": "1,300",
        "image": "assets/villa3.png",
        "rating": 4.3
      },
      {
        "title": "BG789",
        "price": "1,500",
        "image": "assets/villa4.png",
        "rating": 4.7
      },
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],

      /// APPBAR
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: const Text(
          "Villas",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      /// GRID VIEW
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

                /// NAVIGATE TO DETAIL SCREEN
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const VillaDetailScreen(),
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

                  /// FAVORITE BUTTON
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
                          ),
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

      /// BOTTOM NAVIGATION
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