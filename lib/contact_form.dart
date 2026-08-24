import 'package:flutter/material.dart';
import 'app_routes.dart';

class ContactForm extends StatefulWidget {
  const ContactForm({super.key});

  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  final _formkey = GlobalKey<FormState>();

  final TextEditingController fnameController = TextEditingController();
  final TextEditingController lnameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  String? selectedGender;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contact Form"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formkey,

          child: Column(
            children: [

              TextFormField(
                controller: fnameController,
                keyboardType: TextInputType.text,
                decoration: const InputDecoration(
                  labelText: "First Name",
                  hintText: "Enter Your First Name",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 15),

              TextFormField(
                controller: lnameController,
                keyboardType: TextInputType.text,
                decoration: const InputDecoration(
                  labelText: "Last Name",
                  hintText: "Enter Your Last Name",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 15),

              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: "Email",
                  hintText: "Enter Your Email Address",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
              ),
              const SizedBox(height: 15),

              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: "Mobile No",
                  hintText: "Enter Your Mobile No",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.phone),
                ),
              ),
              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                value: selectedGender,
                  decoration: const InputDecoration(

                    labelText: "Gender",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                items: const[
                  DropdownMenuItem(
                    value: "Male",
                    child: Text("Male"),
                  ),
                  DropdownMenuItem(
                    value: "Female",
                    child: Text("Female"),
                  ),
                  DropdownMenuItem(
                    value: "Other",
                    child: Text("Other"),
                  ),
                ],
                onChanged: (value){
                  setState(() {
                    selectedGender = value;
                  });
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: heightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Height",
                  hintText: "Enter Your Height in Cm",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.height),
                ),
              ),
              const SizedBox(height: 15),

              TextFormField(
                controller: weightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Weigth",
                  hintText: "Enter Your weight in Kg",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.monitor_weight),
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: messageController,
                keyboardType: TextInputType.text,
                decoration: const InputDecoration(
                  labelText: "Message",
                  hintText: "Message",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.message),
                  errorMaxLines: 3,
                ),
              ),

              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton(onPressed: () {
                  if (_formkey.currentState!.validate()) {
                    print("Name: ${fnameController.text}");
                    print("Name: ${lnameController.text}");
                    print("Email: ${emailController.text}");
                    print("PhoneNo: ${phoneController.text}");
                    print("Height: ${heightController.text}");
                    print("Weight: ${weightController.text}");
                    print("Message: ${messageController.text}");

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Form Submitted Successfully"),
                      ),
                    );
                  }
                },
                  child: const Text(
                    "submit",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }



































  @override
  void dispose() {
    fnameController.dispose();
    lnameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    heightController.dispose();
    weightController.dispose();
    messageController.dispose();

    super.dispose();
  }

}