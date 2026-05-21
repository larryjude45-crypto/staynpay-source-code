import 'package:flutter/material.dart';

class MyBookingScreen extends StatelessWidget {

  /// RECEIVE BOOKING DATA
  final List<Map<String, dynamic>> bookings;

  const MyBookingScreen({
    super.key,
    required this.bookings,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey[100],

      /// 🔝 APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),

          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: const Text(
          "My Booking",

          style: TextStyle(
            color: Colors.black,
          ),
        ),

        centerTitle: true,

        actions: const [
          Icon(Icons.more_vert, color: Colors.black),
          SizedBox(width: 10),
        ],
      ),

      /// 📄 BODY
      body: Padding(
        padding: const EdgeInsets.all(12),

        child: Column(
          children: [

            /// 🔍 SEARCH BAR
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(25),
              ),

              child: Row(
                children: const [

                  Icon(Icons.search, color: Colors.grey),

                  SizedBox(width: 10),

                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Search...",
                        border: InputBorder.none,
                      ),
                    ),
                  ),

                  Icon(Icons.tune, color: Colors.grey),
                ],
              ),
            ),

            const SizedBox(height: 15),

            /// 📂 TABS
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[300],

                borderRadius: BorderRadius.circular(25),
              ),

              child: Row(
                children: [

                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(25),
                      ),

                      child: const Center(
                        child: Text(
                          "Booked",

                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),

                      child: Center(
                        child: Text("History"),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            /// 📋 BOOKING LIST
            Expanded(
              child: bookings.isEmpty

                  /// EMPTY BOOKING
                  ? const Center(
                      child: Text(
                        "No bookings yet",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    )

                  /// SHOW BOOKINGS
                  : ListView.builder(
                      itemCount: bookings.length,

                      itemBuilder: (context, index) {

                        final booking = bookings[index];

                        return BookingCard(
                          title: booking["title"],
                          location: booking["location"],
                          price: booking["price"],
                          date: booking["date"],
                          guest: booking["guest"],
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 📦 BOOKING CARD
class BookingCard extends StatelessWidget {

  final String title;
  final String location;
  final String price;
  final String date;
  final String guest;

  const BookingCard({
    super.key,
    required this.title,
    required this.location,
    required this.price,
    required this.date,
    required this.guest,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(15),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          /// TITLE + RATING
          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

            children: [

              Text(
                title,

                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              Row(
                children: const [

                  Icon(
                    Icons.star,
                    color: Colors.orange,
                    size: 16,
                  ),

                  SizedBox(width: 3),

                  Text("4.7"),
                ],
              ),
            ],
          ),

          const SizedBox(height: 5),

          /// LOCATION
          Row(
            children: [

              const Icon(
                Icons.location_on,
                size: 14,
                color: Colors.grey,
              ),

              const SizedBox(width: 4),

              Text(
                location,

                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),

          /// PRICE
          Text(
            price,

            style: const TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Divider(),

          /// DATES
          Row(
            children: [

              const Icon(
                Icons.calendar_today,
                size: 14,
                color: Colors.grey,
              ),

              const SizedBox(width: 5),

              const Text("Dates"),

              const Spacer(),

              Text(date),
            ],
          ),

          const SizedBox(height: 5),

          /// GUESTS
          Row(
            children: [

              const Icon(
                Icons.person,
                size: 14,
                color: Colors.grey,
              ),

              const SizedBox(width: 5),

              const Text("Guest"),

              const Spacer(),

              Text(guest),
            ],
          ),
        ],
      ),
    );
  }
}