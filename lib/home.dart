import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool isEditing = false;

  // text controllers
  final nameCtrl = TextEditingController(text: "ApexcifyTechnologys");
  final emailCtrl = TextEditingController(text: "contact@apexcify.com");
  final taglineCtrl = TextEditingController(text: "Innovating the Future 🚀");
  final bioCtrl = TextEditingController(
    text:
        "We are a technology-driven company focused on creating innovative, "
        "scalable and impactful digital solutions for businesses worldwide.",
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.purple],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blueAccent, Colors.purpleAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 30),

              // profile image (fixed)
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Colors.purple, Colors.blue],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    )
                  ],
                ),
                child: const CircleAvatar(
                  radius: 60,
                  backgroundImage: NetworkImage("https://media.licdn.com/dms/image/v2/D4D0BAQFIFVIxr_EfTA/company-logo_200_200/B4DZhw5edGG8AI-/0/1754240783263?e=1758758400&v=beta&t=FiQp9MOkYoB71d9OEJBISzs2tg8Mv84D2f3MQeuFSPI"),
                ),
              ),

              const SizedBox(height: 20),

              // details card
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    )
                  ],
                ),
                child: Column(
                  children: [
                    buildField("Name", nameCtrl, Icons.person),
                    const Divider(),
                    buildField("Email", emailCtrl, Icons.email),
                    const Divider(),
                    buildField("Tagline", taglineCtrl, Icons.work),
                    const Divider(),
                    buildField("Bio", bioCtrl, Icons.info, maxLines: 3),
                  ],
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: isEditing ? Colors.green : Colors.purple,
        onPressed: () {
          setState(() {
            isEditing = !isEditing;
          });

          if (!isEditing) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Profile saved ✅")),
            );
          }
        },
        child: Icon(isEditing ? Icons.save : Icons.edit, color: Colors.white),
      ),
    );
  }

  // helper widget for editable/view field
  Widget buildField(String label, TextEditingController ctrl, IconData icon,
      {int maxLines = 1}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(width: 10),
        Expanded(
          child: isEditing
              ? TextFormField(
                  controller: ctrl,
                  maxLines: maxLines,
                  decoration: InputDecoration(
                    labelText: label,
                    border: const OutlineInputBorder(),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(ctrl.text, style: const TextStyle(fontSize: 16)),
                ),
        ),
      ],
    );
  }
}
