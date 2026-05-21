import 'dart:math';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'otpscreen.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() =>
      _CreateAccountScreenState();
}

class _CreateAccountScreenState
    extends State<CreateAccountScreen> {

  bool hidePassword = true;

  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  /// GENERATE OTP
  Future<String> generateAndStoreOtp(String email) async {

    final otp =
        (Random().nextInt(9000) + 1000).toString();

    await FirebaseFirestore.instance
        .collection('otps')
        .doc(email)
        .set({
      'otp': otp,
      'expiresAt': Timestamp.fromDate(
        DateTime.now().add(
          const Duration(minutes: 5),
        ),
      ),
    });

    return otp;
  }

  /// SEND OTP EMAIL
  Future<void> sendOtpToEmail(
      String email,
      String otp,
      ) async {

    final HttpsCallable callable =
    FirebaseFunctions.instance
        .httpsCallable('sendOtpEmail');

    await callable.call({
      'email': email,
      'otp': otp,
    });
  }

  /// CREATE ACCOUNT FLOW
  Future<void> createAccount() async {

    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all fields"),
        ),
      );

      return;
    }

    try {

      /// CHECK IF EMAIL EXISTS
      final methods = await FirebaseAuth.instance
          .fetchSignInMethodsForEmail(email);

      if (methods.isNotEmpty) {

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Email already registered"),
          ),
        );

        return;
      }

      /// GENERATE OTP
      final otp = await generateAndStoreOtp(email);

      print("OTP GENERATED: $otp");

      /// SEND OTP EMAIL
try {

  await sendOtpToEmail(email, otp);

  print("OTP EMAIL SENT");

} catch (e) {

  print("EMAIL ERROR: $e");

}

      /// NAVIGATE TO OTP SCREEN
      if (!mounted) return;

      Navigator.push(
        context,

        PageRouteBuilder(
          transitionDuration:
          const Duration(milliseconds: 400),

          pageBuilder:
              (context, animation, secondaryAnimation) =>
              OtpScreen(
                name: name,
                email: email,
                password: password,
              ),

          transitionsBuilder:
              (context,
              animation,
              secondaryAnimation,
              child) {

            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;

            const curve = Curves.easeInOut;

            final tween = Tween(
              begin: begin,
              end: end,
            ).chain(
              CurveTween(curve: curve),
            );

            final offsetAnimation =
            animation.drive(tween);

            return SlideTransition(
              position: offsetAnimation,
              child: child,
            );
          },
        ),
      );

    } catch (e) {

      print("CREATE ACCOUNT ERROR: $e");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 25,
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
                    size: 22,
                  ),
                ),

                const SizedBox(height: 40),

                const Center(
                  child: Text(
                    "Create Account",

                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),

                const SizedBox(height: 50),

                /// FULL NAME
                const Text(
                  "Full Name",

                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: nameController,

                  decoration: InputDecoration(
                    hintText: "Enter your name",

                    filled: true,
                    fillColor: const Color(0xFFF5F5F5),

                    contentPadding:
                    const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 18,
                    ),

                    border: OutlineInputBorder(
                      borderRadius:
                      BorderRadius.circular(12),

                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                /// EMAIL
                const Text(
                  "E-mail",

                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: emailController,

                  decoration: InputDecoration(
                    hintText: "Enter your email",

                    filled: true,
                    fillColor: const Color(0xFFF5F5F5),

                    contentPadding:
                    const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 18,
                    ),

                    border: OutlineInputBorder(
                      borderRadius:
                      BorderRadius.circular(12),

                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                /// PASSWORD
                const Text(
                  "Password",

                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: passwordController,
                  obscureText: hidePassword,

                  decoration: InputDecoration(
                    hintText: "Enter your password",

                    filled: true,
                    fillColor: const Color(0xFFF5F5F5),

                    contentPadding:
                    const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 18,
                    ),

                    suffixIcon: IconButton(
                      icon: Icon(
                        hidePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),

                      onPressed: () {
                        setState(() {
                          hidePassword =
                          !hidePassword;
                        });
                      },
                    ),

                    border: OutlineInputBorder(
                      borderRadius:
                      BorderRadius.circular(12),

                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 35),

                /// BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 58,

                  child: ElevatedButton(
                    onPressed: createAccount,

                    style:
                    ElevatedButton.styleFrom(
                      backgroundColor:
                      const Color(0xFF2F5BD3),

                      elevation: 0,

                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(14),
                      ),
                    ),

                    child: const Text(
                      "Create Account",

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}