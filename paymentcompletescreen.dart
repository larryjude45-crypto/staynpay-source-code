import 'package:flutter/material.dart';
import 'homescreen.dart';

class PaymentCompleteScreen extends StatelessWidget {
  const PaymentCompleteScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        /// BACK BUTTON
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),

          onPressed: () {

            /// GO BACK TO PREVIOUS SCREEN
            Navigator.pop(context);
          },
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

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [

              const Spacer(),

              /// PAYMENT IMAGE DESIGN
              Stack(
                alignment: Alignment.center,

                children: [

                  /// BACK CARD
                  Container(
                    height: 150,
                    width: 200,

                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F4F4),
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),

                  /// SMALL CARD
                  Positioned(
                    top: 20,

                    child: Container(
                      height: 90,
                      width: 90,

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),

                      child: Padding(
                        padding: const EdgeInsets.all(12),

                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,

                          children: [

                            Container(
                              height: 4,
                              width: 30,

                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius:
                                BorderRadius.circular(10),
                              ),
                            ),

                            const SizedBox(height: 10),

                            Container(
                              height: 22,
                              width: double.infinity,

                              decoration: BoxDecoration(
                                color: const Color(0xFFEAF2FF),
                                borderRadius:
                                BorderRadius.circular(8),
                              ),
                            ),

                            const SizedBox(height: 12),

                            Container(
                              height: 12,
                              width: 18,

                              decoration: BoxDecoration(
                                color: Colors.green.shade300,
                                borderRadius:
                                BorderRadius.circular(4),
                              ),
                            ),

                            const SizedBox(height: 8),

                            Container(
                              height: 5,
                              width: 45,

                              decoration: BoxDecoration(
                                color: Colors.green.shade300,
                                borderRadius:
                                BorderRadius.circular(10),
                              ),
                            ),

                            const SizedBox(height: 5),

                            Container(
                              height: 5,
                              width: 35,

                              decoration: BoxDecoration(
                                color: Colors.green.shade200,
                                borderRadius:
                                BorderRadius.circular(10),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  /// FRONT PAYMENT BAR
                  Positioned(
                    bottom: 10,

                    child: Container(
                      height: 70,
                      width: 190,

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),

                      child: Row(
                        children: [

                          const SizedBox(width: 12),

                          /// CHECK ICON
                          Container(
                            height: 32,
                            width: 32,

                            decoration: const BoxDecoration(
                              color: Color(0xFF57C466),
                              shape: BoxShape.circle,
                            ),

                            child: const Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),

                          const SizedBox(width: 12),

                          /// BLUE LINES
                          Expanded(
                            child: Column(
                              mainAxisAlignment:
                              MainAxisAlignment.center,
                              crossAxisAlignment:
                              CrossAxisAlignment.start,

                              children: [

                                Container(
                                  height: 10,
                                  width: 75,

                                  decoration: BoxDecoration(
                                    color:
                                    const Color(0xFF2D5BFF),
                                    borderRadius:
                                    BorderRadius.circular(10),
                                  ),
                                ),

                                const SizedBox(height: 8),

                                Container(
                                  height: 10,
                                  width: 55,

                                  decoration: BoxDecoration(
                                    color:
                                    const Color(0xFF2D5BFF),
                                    borderRadius:
                                    BorderRadius.circular(10),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              /// TITLE
              const Center(
                child: Text(
                  "Payment Complete",
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              /// DESCRIPTION
              Center(
                child: Text(
                  "",
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey.shade500,
                    height: 1.5,
                  ),
                ),
              ),

              const Spacer(),

              /// CLOSE BUTTON
              SizedBox(
                width: 170,
                height: 55,

                child: OutlinedButton(
                  onPressed: () {

                    /// GO TO HOME SCREEN
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                        const HomeScreen(),
                      ),

                          (route) => false,
                    );
                  },

                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(
                      color: Color(0xFF2D5BFF),
                      width: 1.5,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(30),
                    ),
                  ),

                  child: const Text(
                    "Close",
                    style: TextStyle(
                      color: Color(0xFF2D5BFF),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}