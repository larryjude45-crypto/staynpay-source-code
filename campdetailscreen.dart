import 'package:flutter/material.dart';
import 'request_to_bookscreen.dart';

class CampDetailScreen extends StatelessWidget {

  final Map<String, dynamic> camp;

  const CampDetailScreen({
    super.key,
    required this.camp,
  });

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
              camp["image"],
              fit: BoxFit.cover,
            ),
          ),

          /// TOP BAR
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 10,
              ),

              child: Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

                children: [

                  /// BACK BUTTON
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },

                    child: Container(
                      padding: const EdgeInsets.all(10),

                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.35),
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
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  /// MENU BUTTON
                  Container(
                    padding: const EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.35),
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

          /// WHITE CONTAINER
          Align(
            alignment: Alignment.bottomCenter,

            child: Container(
              height:
              MediaQuery.of(context).size.height * 0.64,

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

                  /// CAMP TITLE
                  Text(
                    camp["title"],

                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  /// LOCATION + RATING
                  Row(
                    children: [

                      const Icon(
                        Icons.location_on,
                        color: Colors.blue,
                        size: 18,
                      ),

                      const SizedBox(width: 5),

                      const Text(
                        "Bolinao, Pangasinan",

                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),

                      const SizedBox(width: 20),

                      const Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 18,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        camp["rating"]?.toString() ?? "4.6",

                        style: const TextStyle(
                          fontSize: 15,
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
                    "Experience the outdoors like never before with this cozy campsite on StayNPay. Ideal for weekend trips, this space offers a safe camping area, open skies, and a calm environment away from city noise.",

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

                          Text(
                            camp["price"],

                            style: const TextStyle(
                              fontSize: 38,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      /// BOOK BUTTON
                      ElevatedButton(
                        onPressed: () {

                          /// NAVIGATE TO REQUEST TO BOOK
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

                          shape: RoundedRectangleBorder(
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