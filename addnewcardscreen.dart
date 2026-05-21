import 'package:flutter/material.dart';
import 'package:staynpay/request_to_bookscreen.dart';

class AddNewCardScreen extends StatefulWidget {
  const AddNewCardScreen({super.key});

  @override
  State<AddNewCardScreen> createState() =>
      _AddNewCardScreenState();
}

class _AddNewCardScreenState
    extends State<AddNewCardScreen> {

  final TextEditingController cardNumberController =
  TextEditingController();

  final TextEditingController holderNameController =
  TextEditingController();

  final TextEditingController expiryController =
  TextEditingController();

  final TextEditingController cvvController =
  TextEditingController();

  String cardNumber =
      "XXXX - XXXX - XXXX - XXXX";

  String holderName = "Your Name";

  @override
  void initState() {
    super.initState();

    /// LIVE CARD NUMBER
    cardNumberController.addListener(() {

      setState(() {

        if (cardNumberController.text.isEmpty) {

          cardNumber =
          "XXXX - XXXX - XXXX - XXXX";

        } else {

          cardNumber = formatCardNumber(
            cardNumberController.text,
          );
        }
      });
    });

    /// LIVE HOLDER NAME
    holderNameController.addListener(() {

      setState(() {

        if (holderNameController.text.isEmpty) {

          holderName = "Your Name";

        } else {

          holderName =
              holderNameController.text;
        }
      });
    });
  }

  /// FORMAT CARD NUMBER
  String formatCardNumber(String input) {

    input = input.replaceAll(" ", "");

    String formatted = "";

    for (int i = 0; i < input.length; i++) {

      if (i != 0 && i % 4 == 0) {
        formatted += " - ";
      }

      formatted += input[i];
    }

    return formatted;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,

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
          "Add New Card",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),

        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(
              Icons.more_vert,
              color: Colors.black,
            ),
          ),
        ],
      ),

      body: Padding(
        padding:
        const EdgeInsets.symmetric(horizontal: 18),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            /// CARD DESIGN
            Container(
              height: 250,
              width: double.infinity,

              decoration: BoxDecoration(
                borderRadius:
                BorderRadius.circular(18),

                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF2D5BFF),
                    Color(0xFF9AB0FF),
                  ],

                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),

              child: Stack(
                children: [

                  /// DESIGN CIRCLE
                  Positioned(
                    top: -20,
                    right: -20,

                    child: Container(
                      height: 120,
                      width: 120,

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color:
                        Colors.white.withOpacity(0.08),
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: -30,
                    right: 20,

                    child: Container(
                      height: 100,
                      width: 100,

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color:
                        Colors.white.withOpacity(0.08),
                      ),
                    ),
                  ),

                  Padding(
                    padding:
                    const EdgeInsets.all(18),

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        /// LOGO
                        Row(
                          children: [

                            Container(
                              height: 20,
                              width: 20,

                              decoration:
                              const BoxDecoration(
                                color: Colors.white70,
                                shape: BoxShape.circle,
                              ),
                            ),

                            Transform.translate(
                              offset:
                              const Offset(-8, 0),

                              child: Container(
                                height: 20,
                                width: 20,

                                decoration:
                                const BoxDecoration(
                                  color: Colors.white38,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),

                            const SizedBox(width: 5),

                            const Text(
                              "Maestro Kard",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),

                        const Spacer(),

                        /// LIVE CARD NUMBER
                        Text(
                          cardNumber,

                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            letterSpacing: 1,
                            fontWeight:
                            FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 15),

                        const Text(
                          "Holder Name",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                        ),

                        const SizedBox(height: 3),

                        /// LIVE HOLDER NAME
                        Text(
                          holderName,

                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight:
                            FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            /// CARD NUMBER
            const Text(
              "Card Number",
              style: TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 10),

            customTextField(
              controller: cardNumberController,
              hint: "Enter Card Number",
              keyboardType:
              TextInputType.number,
            ),

            const SizedBox(height: 22),

            /// HOLDER NAME
            const Text(
              "Card Holder Name",
              style: TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 10),

            customTextField(
              controller: holderNameController,
              hint: "Enter Holder Name",
            ),

            const SizedBox(height: 22),

            /// EXPIRED + CVV
            Row(
              children: [

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      const Text(
                        "Expired",
                        style: TextStyle(
                          fontWeight:
                          FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 10),

                      customTextField(
                        controller:
                        expiryController,
                        hint: "MM/YY",
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      const Text(
                        "CVV Code",
                        style: TextStyle(
                          fontWeight:
                          FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 10),

                      customTextField(
                        controller: cvvController,
                        hint: "CVV",
                        keyboardType:
                        TextInputType.number,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const Spacer(),

            /// ADD CARD BUTTON
            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  const Color(0xFF2D5BFF),

                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(14),
                  ),

                  elevation: 0,
                ),

                onPressed: () {

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          Request_To_BookScreen(

                            /// SEND NAME
                            cardHolderName:
                            holderName,

                            /// SEND CARD NUMBER
                            cardNumber:
                            cardNumber,
                          ),
                    ),
                  );
                },

                child: const Text(
                  "Add Card",
                  style: TextStyle(
                    fontSize: 16,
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

  Widget customTextField({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType =
        TextInputType.text,
  }) {

    return SizedBox(
      height: 55,

      child: TextField(
        controller: controller,
        keyboardType: keyboardType,

        decoration: InputDecoration(
          hintText: hint,

          hintStyle: TextStyle(
            color: Colors.grey.shade400,
          ),

          filled: true,
          fillColor: Colors.white,

          contentPadding:
          const EdgeInsets.symmetric(
            horizontal: 18,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(30),

            borderSide: BorderSide(
              color: Colors.grey.shade300,
            ),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(30),

            borderSide: const BorderSide(
              color: Color(0xFF2D5BFF),
            ),
          ),
        ),
      ),
    );
  }
}