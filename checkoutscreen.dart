import 'package:flutter/material.dart';
import 'paymentcompletescreen.dart';

class CheckoutScreen extends StatelessWidget {

  /// RECEIVE DATA
  final String dates;
  final String guest;
  final String roomType;
  final String phone;
  final String price;

  const CheckoutScreen({
    super.key,
    required this.dates,
    required this.guest,
    required this.roomType,
    required this.phone,
    required this.price,
  });

  /// PAYMENT SLIDE
  void showPaymentOptions(BuildContext context) {

    int selectedIndex = 0;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,

      builder: (context) {

        return StatefulBuilder(
          builder: (context, setState) {

            return Container(
              height: 330,
              padding: const EdgeInsets.all(20),

              decoration: const BoxDecoration(
                color: Color(0xFFF5F5F5),
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  /// TOP
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                    children: [

                      const Text(
                        "Payment Method",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// CREDIT CARD
                  paymentTile(
                    icon: "💳",
                    title: "Credit Card",
                    index: 0,
                    selectedIndex: selectedIndex,

                    onTap: () {

                      setState(() {
                        selectedIndex = 0;
                      });
                    },
                  ),

                  const SizedBox(height: 15),

                  /// VISA
                  paymentTile(
                    icon: "VISA",
                    title: "Visa",
                    index: 1,
                    selectedIndex: selectedIndex,

                    onTap: () {

                      setState(() {
                        selectedIndex = 1;
                      });
                    },
                  ),

                  const Spacer(),

                  /// CONFIRM BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 58,

                    child: ElevatedButton(
                      onPressed: () {

                        /// CLOSE BOTTOM SHEET
                        Navigator.pop(context);

                        /// GO TO PAYMENT COMPLETE
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                            const PaymentCompleteScreen(),
                          ),
                        );
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        const Color(0xFF2F5BD3),

                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(16),
                        ),
                      ),

                      child: const Text(
                        "Confirm and Pay",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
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

  /// PAYMENT TILE
  Widget paymentTile({
    required String icon,
    required String title,
    required int index,
    required int selectedIndex,
    required VoidCallback onTap,
  }) {

    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 18,
        ),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),

        child: Row(
          children: [

            Text(
              icon,
              style: const TextStyle(fontSize: 24),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            Container(
              width: 22,
              height: 22,

              decoration: BoxDecoration(
                borderRadius:
                BorderRadius.circular(6),

                color: selectedIndex == index
                    ? const Color(0xFF2F5BD3)
                    : Colors.transparent,

                border: Border.all(
                  color: selectedIndex == index
                      ? const Color(0xFF2F5BD3)
                      : Colors.grey.shade400,
                ),
              ),

              child: selectedIndex == index
                  ? const Icon(
                Icons.check,
                size: 16,
                color: Colors.white,
              )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    double totalPrice =
        double.parse(price) + 200;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),

      appBar: AppBar(
        backgroundColor:
        const Color(0xFFF8F8F8),

        elevation: 0,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),

          onPressed: () =>
              Navigator.pop(context),
        ),

        centerTitle: true,

        title: const Text(
          "Checkout",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w700,
            fontSize: 22,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            /// BOOKING CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.circular(18),

                border: Border.all(
                  color: Colors.grey.shade300,
                ),
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  const Text(
                    "Your Booking",
                    style: TextStyle(
                      color: Color(0xFF2F5BD3),
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 20),

                  buildBookingRow(
                    Icons.calendar_today_outlined,
                    "Dates",
                    dates,
                  ),

                  const SizedBox(height: 18),

                  buildBookingRow(
                    Icons.person_outline,
                    "Guest",
                    guest,
                  ),

                  const SizedBox(height: 18),

                  buildBookingRow(
                    Icons.meeting_room_outlined,
                    "Room type",
                    roomType,
                  ),

                  const SizedBox(height: 18),

                  buildBookingRow(
                    Icons.phone_outlined,
                    "Phone",
                    phone,
                  ),

                  const SizedBox(height: 20),

                  Divider(
                    color: Colors.grey.shade300,
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Price Details",
                    style: TextStyle(
                      color: Color(0xFF2F5BD3),
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 20),

                  buildPriceRow(
                    "Price",
                    "₱$price",
                  ),

                  const SizedBox(height: 15),

                  buildPriceRow(
                    "Admin fee",
                    "₱200",
                  ),

                  const SizedBox(height: 15),

                  buildPriceRow(
                    "Total price",
                    "₱${totalPrice.toStringAsFixed(0)}",
                    isBold: true,
                  ),
                ],
              ),
            ),

            const Spacer(),

            /// PAYMENT BUTTON
            SizedBox(
              width: double.infinity,
              height: 58,

              child: ElevatedButton(
                onPressed: () {
                  showPaymentOptions(context);
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  const Color(0xFF2F5BD3),

                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(16),
                  ),
                ),

                child: const Text(
                  "Select Payment",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  /// BOOKING ROW
  Widget buildBookingRow(
      IconData icon,
      String title,
      String value,
      ) {

    return Row(
      children: [

        Icon(
          icon,
          color: Colors.grey,
          size: 22,
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
            ),
          ),
        ),

        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  /// PRICE ROW
  Widget buildPriceRow(
      String title,
      String value, {
        bool isBold = false,
      }) {

    return Row(
      mainAxisAlignment:
      MainAxisAlignment.spaceBetween,

      children: [

        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight:
            isBold
                ? FontWeight.bold
                : FontWeight.normal,
          ),
        ),

        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight:
            isBold
                ? FontWeight.bold
                : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}