import 'package:flutter/material.dart';
import 'package:smart_water_application/screens/Home_page.dart';

class CreateAccount extends StatefulWidget {
  const CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  final formKey = GlobalKey<FormState>();
  final SmartCardController = TextEditingController();
  final userController = TextEditingController();
  final cityController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Create Account",
          style: TextStyle(
            color: Colors.black,
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 40),
              TextFormField(
                controller: userController,
                decoration: InputDecoration(
                  suffixIcon: Icon(Icons.account_circle),
                  suffixIconColor: Colors.deepPurple,

                  labelText: "User Name",
                  hintText: 'Enter User Name',
                  hintStyle: TextStyle(color: Colors.black26),

                  iconColor: Colors.blue,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "pleas enter your name";
                  }

                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: passwordController,
                decoration: InputDecoration(
                  suffixIcon: Icon(Icons.password),
                  suffixIconColor: Colors.deepPurple,

                  labelText: "Password",
                  hintText: ' Enter Password ',
                  hintStyle: TextStyle(color: Colors.black26),

                  iconColor: Colors.blue,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return " enter your password";
                  }
                  if (value.length < 6) {
                    return " password is short ,mast 6 number";
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: SmartCardController,
                decoration: InputDecoration(
                  suffixIcon: Icon(Icons.add_card),
                  suffixIconColor: Colors.deepPurple,

                  labelText: "Smart card",
                  hintStyle: TextStyle(color: Colors.black26),
                  hintText: 'Smart card',
                  //iconColor: Colors.blue,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "من فضلك ادخل رقم الكرت   ";
                  }
                  final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
                  if (!emailRegex.hasMatch(value)) {
                    return "رقم الكرت غير صحيح";
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: cityController,
                decoration: InputDecoration(
                  suffixIcon: Icon(Icons.location_city_rounded),
                  suffixIconColor: Colors.deepPurple,
                  labelText: " city",
                  hintText: 'city',
                  hintStyle: TextStyle(color: Colors.black26),
                  iconColor: Colors.blue,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                //obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return " city name ";
                  }

                  return null;
                },
              ),
              SizedBox(height: 15),
               ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          " تم انشاء الحساب ",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    );
                  }
                },
                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return Home_Page();
                          },
                        ),
                      );
                    },
                    child: Text("ٍSend", style: TextStyle(color: Colors.black)),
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
