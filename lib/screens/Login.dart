import 'package:flutter/material.dart';
import 'package:smart_water_application/screens/Create_Account.dart';
import 'package:smart_water_application/screens/Home_page.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();
  final SmartcardController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        title: Center(
          child: Text(
            "Welcome Smart Water",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 28,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      ),
      body: Container(
        color: Colors.white10,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Center(
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  SizedBox(height: 30),
                  CircleAvatar(
                    radius: 80,
                    backgroundImage: AssetImage("assets/images.png"),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "login",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: SmartcardController,
                    decoration: InputDecoration(
                      labelText: "Smart card",
                      hintText: 'Smart card',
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
                  //  prefixIcon: Icon(Icons.lock),
                  TextFormField(
                    controller: passwordController,
                    decoration: InputDecoration(
                      labelText: "Enter Password",
                      hintText: 'Password',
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
                        return "من فضلك أدخل كلمة المرور";
                      }
                      if (value.length < 6) {
                        return "كلمة المرور يجب أن تكون على الأقل 6 أحرف";
                      }
                      return null;
                    },
                  ),
                  Text("اذا لم يكون لديك الكرت الذكي ف يمكنك انشاء "),
                  SizedBox(height: 15),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                " تم التحقق بنجاح",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          );
                        }
                      },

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
                        child: Text(
                          "ٍSend",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 15),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return CreateAccount();
                          },
                        ),
                      );
                    },
                    child: Text(
                      "Create New Account",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.blue,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
