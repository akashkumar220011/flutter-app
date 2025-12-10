import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'login_page.dart';

class SignupPage extends StatelessWidget {
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[400],
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Sign Up",
                  style: TextStyle(fontSize: 40, color: Colors.white)),
              SizedBox(height: 30),

              TextField(
                controller: email,
                decoration: InputDecoration(
                    filled: true, fillColor: Colors.white, hintText: "Email"),
              ),
              SizedBox(height: 15),

              TextField(
                controller: password,
                obscureText: true,
                decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: "Password"),
              ),
              SizedBox(height: 20),

              ElevatedButton(
                style:
                    ElevatedButton.styleFrom(backgroundColor: Colors.black),
                onPressed: () {
                  bool created = authService.signup(
                      email.text.trim(), password.text.trim());

                  if (created) {
                    Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (_) => LoginPage()));
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text("User already exists")));
                  }
                },
                child: Text("Create Account"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
