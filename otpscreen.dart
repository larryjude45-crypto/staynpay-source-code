import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class OtpScreen extends StatefulWidget {

  final String name;
  final String email;
  final String password;

  const OtpScreen({
    super.key,
    required this.name,
    required this.email,
    required this.password,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {

  final TextEditingController otp1 =
  TextEditingController();

  final TextEditingController otp2 =
  TextEditingController();

  final TextEditingController otp3 =
  TextEditingController();

  final TextEditingController otp4 =
  TextEditingController();

  bool isLoading = false;

  /// VERIFY OTP
  Future<void> verifyOtp() async {

    final enteredOtp =
        otp1.text +
            otp2.text +
            otp3.text +
            otp4.text;

    if (enteredOtp.length != 4) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Enter complete OTP"),
        ),
      );

      return;
    }

    setState(() {
      isLoading = true;
    });

    try {

      final doc = await FirebaseFirestore.instance
          .collection('otps')
          .doc(widget.email)
          .get();

      if (!doc.exists) {

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("OTP not found"),
          ),
        );

        setState(() {
          isLoading = false;
        });

        return;
      }

      final storedOtp = doc['otp'];

      if (enteredOtp == storedOtp) {

        /// CREATE ACCOUNT
        await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
          email: widget.email,
          password: widget.password,
        );

        /// SAVE USER INFO
        final user =
            FirebaseAuth.instance.currentUser;

        await FirebaseFirestore.instance
            .collection('users')
            .doc(user!.uid)
            .set({
          'name': widget.name,
          'email': widget.email,
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Account Created"),
          ),
        );

        Navigator.pop(context);

      } else {

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Invalid OTP"),
          ),
        );
      }

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
        ),
      );
    }

    setState(() {
      isLoading = false;
    });
  }

  Widget otpBox(
      TextEditingController controller,
      bool autoFocus,
      ) {

    return SizedBox(
      width: 65,
      height: 65,

      child: TextField(
        controller: controller,

        autofocus: autoFocus,

        keyboardType: TextInputType.number,

        textAlign: TextAlign.center,

        maxLength: 1,

        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1A1A2E),
        ),

        decoration: InputDecoration(
          counterText: "",

          filled: true,
          fillColor: const Color(0xFFF2F2F2),

          enabledBorder: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(20),

            borderSide: BorderSide.none,
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(20),

            borderSide: const BorderSide(
              color: Color(0xFF2F5BD3),
              width: 1.5,
            ),
          ),
        ),

        onChanged: (value) {

          if (value.isNotEmpty) {
            FocusScope.of(context).nextFocus();
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 10),

              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },

                icon: const Icon(
                  Icons.arrow_back,
                ),
              ),

              const SizedBox(height: 60),

              const Center(
                child: Text(
                  "Enter OTP",

                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              Center(
                child: Text(
                  "We have just sent you 4 digit code via your email",

                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),

              const SizedBox(height: 5),

              Center(
                child: Text(
                  widget.email,

                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 50),

              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceEvenly,

                children: [

                  otpBox(otp1, true),
                  otpBox(otp2, false),
                  otpBox(otp3, false),
                  otpBox(otp4, false),
                ],
              ),

              const SizedBox(height: 55),

              SizedBox(
                width: double.infinity,
                height: 60,

                child: ElevatedButton(
                  onPressed:
                  isLoading ? null : verifyOtp,

                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    const Color(0xFF2F5BD3),

                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(16),
                    ),
                  ),

                  child: isLoading
                      ? const CircularProgressIndicator(
                    color: Colors.white,
                  )
                      : const Text(
                    "Continue",

                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 35),

              Center(
                child: RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 16,
                    ),

                    children: [

                      TextSpan(
                        text: "Didn’t receive code? ",
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      TextSpan(
                        text: "Resend Code",
                        style: TextStyle(
                          color: Color(0xFF2F5BD3),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}