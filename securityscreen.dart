import 'package:flutter/material.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  bool faceID = true;
  bool rememberPassword = true;
  bool touchID = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        backgroundColor: Colors.grey[100],
        elevation: 0,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),

          /// BACK BUTTON
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        centerTitle: true,

        title: const Text(
          'Security',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: Colors.grey.shade300,
            ),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              buildSwitchTile(
                title: "Face ID",
                value: faceID,

                onChanged: (value) {
                  setState(() {
                    faceID = value;
                  });
                },
              ),

              buildSwitchTile(
                title: "Remember Password",
                value: rememberPassword,

                onChanged: (value) {
                  setState(() {
                    rememberPassword = value;
                  });
                },
              ),

              buildSwitchTile(
                title: "Touch ID",
                value: touchID,

                onChanged: (value) {
                  setState(() {
                    touchID = value;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildSwitchTile({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 5,
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Text(
            title,

            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),

          Switch(
            value: value,
            onChanged: onChanged,

            activeColor: Colors.white,
            activeTrackColor: Colors.blue,

            inactiveThumbColor: Colors.white,
            inactiveTrackColor: Colors.grey,
          ),
        ],
      ),
    );
  }
}