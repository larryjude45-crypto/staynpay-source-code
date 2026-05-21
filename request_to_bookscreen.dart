import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'checkoutscreen.dart';
import 'addnewcardscreen.dart';

class Request_To_BookScreen extends StatefulWidget {

  /// RECEIVE CARD INFO
  final String cardHolderName;
  final String cardNumber;

  const Request_To_BookScreen({
    super.key,
    this.cardHolderName = "FastPayz",
    this.cardNumber = "******6587",
  });

  @override
  State<Request_To_BookScreen> createState() =>
      _RequestToBookScreenState();
}

class _RequestToBookScreenState
    extends State<Request_To_BookScreen> {

  int guestCount = 1;

  DateTime? checkInDate;
  DateTime? checkOutDate;

  int totalNights = 0;

  final int villaPrice = 1300;
  final int cleaningFee = 5;
  final int serviceFee = 5;

  Future<void> selectCheckInDate() async {

    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (picked != null) {

      setState(() {

        checkInDate = picked;

        if (checkOutDate != null &&
            checkOutDate!.isBefore(checkInDate!)) {

          checkOutDate = null;
        }

        calculateNights();
      });
    }
  }

  Future<void> selectCheckOutDate() async {

    if (checkInDate == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select Check-In first"),
        ),
      );

      return;
    }

    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: checkInDate!,
      firstDate: checkInDate!,
      lastDate: DateTime(2030),
    );

    if (picked != null) {

      setState(() {
        checkOutDate = picked;
        calculateNights();
      });
    }
  }

  void calculateNights() {

    if (checkInDate != null &&
        checkOutDate != null) {

      totalNights =
          checkOutDate!
              .difference(checkInDate!)
              .inDays;

      if (totalNights < 1) {
        totalNights = 1;
      }
    }
  }

  String formatDate(DateTime? date) {

    if (date == null) {
      return "Select Date";
    }

    return DateFormat('MMM d, yyyy').format(date);
  }

  @override
  Widget build(BuildContext context) {

    int totalPayment =
        (villaPrice * totalNights) +
            cleaningFee +
            serviceFee;

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),

        centerTitle: true,

        title: const Text(
          "Request to book",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 10,
          ),

          child: Column(
            children: [

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      /// DATE
                      const Text(
                        "Date",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Row(
                        children: [

                          /// CHECK IN
                          Expanded(
                            child: GestureDetector(
                              onTap: selectCheckInDate,

                              child: Container(
                                padding: const EdgeInsets.all(16),

                                decoration: BoxDecoration(
                                  color: const Color(0xFFF5F5F5),
                                  borderRadius:
                                  BorderRadius.circular(16),
                                ),

                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,

                                  children: [

                                    const Row(
                                      children: [
                                        Icon(
                                          Icons.calendar_today_outlined,
                                          size: 18,
                                        ),

                                        SizedBox(width: 8),

                                        Text("Check - In"),
                                      ],
                                    ),

                                    const SizedBox(height: 15),

                                    Text(
                                      formatDate(checkInDate),

                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 15),

                          /// CHECK OUT
                          Expanded(
                            child: GestureDetector(
                              onTap: selectCheckOutDate,

                              child: Container(
                                padding: const EdgeInsets.all(16),

                                decoration: BoxDecoration(
                                  color: const Color(0xFFF5F5F5),
                                  borderRadius:
                                  BorderRadius.circular(16),
                                ),

                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,

                                  children: [

                                    const Row(
                                      children: [
                                        Icon(
                                          Icons.calendar_today_outlined,
                                          size: 18,
                                        ),

                                        SizedBox(width: 8),

                                        Text("Check - Out"),
                                      ],
                                    ),

                                    const SizedBox(height: 15),

                                    Text(
                                      formatDate(checkOutDate),

                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      /// GUEST
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,

                        children: [

                          const Text(
                            "Guest",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          Row(
                            children: [

                              IconButton(
                                onPressed: () {

                                  if (guestCount > 1) {

                                    setState(() {
                                      guestCount--;
                                    });
                                  }
                                },

                                icon: const Icon(Icons.remove),
                              ),

                              Text(
                                "$guestCount",
                                style: const TextStyle(
                                  fontSize: 18,
                                ),
                              ),

                              IconButton(
                                onPressed: () {

                                  setState(() {
                                    guestCount++;
                                  });
                                },

                                icon: const Icon(Icons.add),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      /// PAY WITH
                      const Text(
                        "Pay With",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Container(
                        padding: const EdgeInsets.all(15),

                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.grey.shade300,
                          ),

                          borderRadius:
                          BorderRadius.circular(16),
                        ),

                        child: Row(
                          children: [

                            Container(
                              padding: const EdgeInsets.all(10),

                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.grey.shade300,
                                ),

                                borderRadius:
                                BorderRadius.circular(10),
                              ),

                              child: const Icon(
                                Icons.wallet_outlined,
                              ),
                            ),

                            const SizedBox(width: 15),

                            /// UPDATED CARD INFO
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,

                                children: [

                                  /// HOLDER NAME
                                  Text(
                                    widget.cardHolderName,
                                    style: const TextStyle(
                                      fontWeight:
                                      FontWeight.w600,
                                    ),
                                  ),

                                  const SizedBox(height: 5),

                                  /// CARD NUMBER
                                  Text(
                                    widget.cardNumber,
                                    style: const TextStyle(
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            /// EDIT BUTTON
                            OutlinedButton(
                              onPressed: () {

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                    const AddNewCardScreen(),
                                  ),
                                );
                              },

                              style: OutlinedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(25),
                                ),

                                side: const BorderSide(
                                  color: Color(0xFF2F5BD3),
                                ),
                              ),

                              child: const Text(
                                "Edit",
                                style: TextStyle(
                                  color: Color(0xFF2F5BD3),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),

                      /// PAYMENT DETAILS
                      const Text(
                        "Payment Details",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 15),

                      buildPaymentRow(
                        "Total : $totalNights Night",
                        "₱${villaPrice * totalNights}",
                      ),

                      buildPaymentRow(
                        "Cleaning Fee",
                        "₱$cleaningFee",
                      ),

                      buildPaymentRow(
                        "Service Fee",
                        "₱$serviceFee",
                      ),

                      const Divider(),

                      buildPaymentRow(
                        "Total Payment",
                        "₱$totalPayment",
                        isBold: true,
                      ),
                    ],
                  ),
                ),
              ),

              /// CHECKOUT BUTTON
              SizedBox(
                width: double.infinity,
                height: 58,

                child: ElevatedButton(
                  onPressed: () {

                    String dates =
                        "${formatDate(checkInDate)} - ${formatDate(checkOutDate)}";

                    String guests =
                        "$guestCount Guest${guestCount > 1 ? 's' : ''}";

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            CheckoutScreen(

                              dates: dates,

                              guest: guests,

                              roomType: "Queen Room",

                              phone: "0214345646",

                              price: totalPayment.toString(),
                            ),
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
                    "Checkout",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildPaymentRow(
      String title,
      String amount, {
        bool isBold = false,
      }) {

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),

      child: Row(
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
            amount,

            style: TextStyle(
              fontSize: 16,
              fontWeight:
              isBold
                  ? FontWeight.bold
                  : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}