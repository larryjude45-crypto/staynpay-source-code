import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() =>
      _NotificationScreenState();
}

class _NotificationScreenState
    extends State<NotificationScreen> {

  bool newEvent = true;
  bool delivery = true;
  bool message = true;
  bool payment = true;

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

          onPressed: () {
            Navigator.pop(context);
          },
        ),

        centerTitle: true,

        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: 10,
          ),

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
              /// TITLE
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 8,
                ),

                child: Align(
                  alignment: Alignment.centerLeft,

                  child: Text(
                    'Messages Notifications',

                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade500,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

              buildSwitchTile(
                title: "New Event",
                value: newEvent,

                onChanged: (value) {
                  setState(() {
                    newEvent = value;
                  });
                },
              ),

              buildSwitchTile(
                title: "Delivery",
                value: delivery,

                onChanged: (value) {
                  setState(() {
                    delivery = value;
                  });
                },
              ),

              Divider(
                color: Colors.grey.shade300,
                height: 20,
              ),

              buildSwitchTile(
                title: "Message",
                value: message,

                onChanged: (value) {
                  setState(() {
                    message = value;
                  });
                },
              ),

              buildSwitchTile(
                title: "Payment",
                value: payment,

                onChanged: (value) {
                  setState(() {
                    payment = value;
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
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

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
            inactiveTrackColor: Colors.grey.shade300,
          ),
        ],
      ),
    );
  }
}