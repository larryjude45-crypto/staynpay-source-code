import 'package:flutter/material.dart';

class PersonalInfoScreen extends StatefulWidget {
  final String firstName;
  final String lastName;

  const PersonalInfoScreen({
    super.key,
    required this.firstName,
    required this.lastName,
  });

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {

  late TextEditingController firstNameController;
  late TextEditingController lastNameController;

  @override
  void initState() {
    super.initState();

    firstNameController =
        TextEditingController(text: widget.firstName);

    lastNameController =
        TextEditingController(text: widget.lastName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 10,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              /// TOP BAR
              Row(
                children: [

                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },

                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.black,
                    ),
                  ),

                  const Expanded(
                    child: Center(
                      child: Text(
                        "Personal Info",

                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.all(8),

                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),

                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: const Icon(
                      Icons.edit_outlined,
                      size: 20,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// FIRST NAME
              const Text(
                "First Name",

                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 10),

              buildTextField(firstNameController),

              const SizedBox(height: 20),

              /// LAST NAME
              const Text(
                "Last Name",

                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 10),

              buildTextField(lastNameController),

              const Spacer(),

              /// SAVE BUTTON
              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE8EDF3),

                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),

                  onPressed: () {

                    Navigator.pop(context, {
                      "firstName": firstNameController.text,
                      "lastName": lastNameController.text,
                    });

                  },

                  child: const Text(
                    "Save Changes",

                    style: TextStyle(
                      color: Colors.grey,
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
    );
  }

  /// CUSTOM TEXTFIELD
  Widget buildTextField(TextEditingController controller) {
    return Container(
      height: 55,

      padding: const EdgeInsets.symmetric(horizontal: 15),

      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),

        borderRadius: BorderRadius.circular(15),
      ),

      alignment: Alignment.centerLeft,

      child: TextField(
        controller: controller,

        decoration: const InputDecoration(
          border: InputBorder.none,
        ),
      ),
    );
  }
}