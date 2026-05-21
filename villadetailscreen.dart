import 'package:flutter/material.dart';
import 'villascreen.dart';
import 'request_to_bookscreen.dart'; // IMPORT REQUEST TO BOOK SCREEN

class VillaDetailScreen extends StatelessWidget {
  const VillaDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Stack(
        children: [

          /// TOP IMAGE
          SizedBox(
            height: 330,
            width: double.infinity,
            child: Image.asset(
              "assets/villa1.png",
              fit: BoxFit.cover,
            ),
          ),

          /// TOP BAR
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
              child: Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

                children: [

                  /// BACK BUTTON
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

                    child: Container(
                      padding: const EdgeInsets.all(8),

                      decoration: BoxDecoration(
                        color:
                        Colors.black.withOpacity(0.3),

                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  /// TITLE
                  const Text(
                    "Detail",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  /// MENU BUTTON
                  Container(
                    padding: const EdgeInsets.all(8),

                    decoration: BoxDecoration(
                      color:
                      Colors.black.withOpacity(0.3),

                      shape: BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.more_vert,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// BOTTOM CONTAINER
          Align(
            alignment: Alignment.bottomCenter,

            child: Container(
              height:
              MediaQuery.of(context).size.height * 0.63,

              width: double.infinity,
              padding: const EdgeInsets.all(25),

              decoration: const BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  /// VILLA NAME
                  const Text(
                    "VI23",

                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  /// LOCATION & RATING
                  Row(
                    children: [

                      const Icon(
                        Icons.location_on,
                        color: Colors.blue,
                        size: 20,
                      ),

                      const SizedBox(width: 5),

                      const Text(
                        "Bolinao, Pangasinan",

                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                      ),

                      const SizedBox(width: 20),

                      const Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 20,
                      ),

                      const SizedBox(width: 5),

                      const Text(
                        "4.6",

                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  /// DESCRIPTION TITLE
                  const Text(
                    "Description",

                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// DESCRIPTION TEXT
                  const Text(
                    "Enjoy a comfortable and affordable stay at this cozy villa, available on StayNPay. Perfect for families, friends, or small groups, this space offers essential amenities, clean rooms, and a relaxing atmosphere all at a budget friendly price. Comfort doesn’t have to be expensive.",

                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black87,
                      height: 1.6,
                    ),
                  ),

                  const Spacer(),

                  /// PRICE & BUTTON
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                    children: [

                      /// PRICE
                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          const Text(
                            "Price",

                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 18,
                            ),
                          ),

                          const SizedBox(height: 8),

                          const Text(
                            "1,300",

                            style: TextStyle(
                              fontSize: 38,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      /// BOOK BUTTON
                      ElevatedButton(
                        onPressed: () {

                          /// NAVIGATE TO REQUEST TO BOOK SCREEN
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                              const Request_To_BookScreen(),
                            ),
                          );
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          const Color(0xFF2D56C8),

                          minimumSize:
                          const Size(160, 65),

                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(18),
                          ),
                        ),

                        child: const Text(
                          "Book Now",

                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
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
  }
}