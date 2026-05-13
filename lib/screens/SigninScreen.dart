import 'package:chatapp/screens/FriendsScreen.dart';
import 'package:chatapp/screens/SignorLogScreen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Signinscreen extends StatelessWidget {
  Signinscreen({super.key});

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Controllers for the text fields
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () =>
              Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (context) => Signorlogscreen(),
          )),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 10),
            Text(
              "Sign in to Chatbox",
              style: TextStyle(
                  fontFamily: "Caros1", color: Colors.black, fontSize: 20),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 60, right: 50, top: 20),
              child: Text(
                "Welcome back! Sign in using your social account or email to continue us",
                style:
                    TextStyle(fontFamily: "circular-std", color: Colors.grey),
              ),
            ),
            Form(
              key: _formKey,
              child: Column(children: [
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Container(
                    width: 350,
                    child: TextFormField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        labelText: "Your Name",
                        labelStyle: TextStyle(
                            color: Color(0xFF24786D), fontFamily: 'Caros1'),
                      ),
                      keyboardType: TextInputType.name,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your name';
                        }
                        return null;
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Container(
                    width: 350,
                    child: TextFormField(
                      controller: _emailController,
                      decoration: InputDecoration(
                          labelText: "Email",
                          labelStyle: TextStyle(
                              color: Color(0xFF24786D), fontFamily: 'Caros1')),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        return null;
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Container(
                    width: 350,
                    child: TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      obscuringCharacter: "*",
                      decoration: InputDecoration(
                          labelText: "Password",
                          labelStyle: TextStyle(
                              color: Color(0xFF24786D), fontFamily: 'Caros1')),
                      keyboardType: TextInputType.text,
                      maxLines: 1,
                      maxLength: 6,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        if (value.length < 6) {
                          return 'Password must be at least 6 characters long';
                        }
                        return null;
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Container(
                    width: 350,
                    child: TextFormField(
                      controller: _confirmPasswordController,
                      obscureText: true,
                      obscuringCharacter: "*",
                      decoration: InputDecoration(
                          labelText: "Confirm  Password",
                          labelStyle: TextStyle(
                              color: Color(0xFF24786D), fontFamily: 'Caros1')),
                      keyboardType: TextInputType.text,
                      maxLines: 1,
                      maxLength: 6,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please confirm your password';
                        }
                        if (value != _passwordController.text) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                    ),
                  ),
                ),
              ]),
            ),
            SizedBox(
              height: 80,
            ),
            Container(
              width: 330,
              decoration: BoxDecoration(
                color: Color(0xFF24786D),
                borderRadius: BorderRadius.circular(16),
              ),
              child: MaterialButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    try {
                      final resond = await FirebaseAuth.instance
                          .createUserWithEmailAndPassword(
                        email: _emailController.text,
                        password: _passwordController.text,
                      );
                      if (resond.user != null) {
                        Navigator.of(context).pushReplacement(MaterialPageRoute(
                          builder: (context) => Friendsscreen(),
                        ));
                      }
                    } catch (e) {
                      print(e);
                    }
                  }
                },
                child: Text(
                  "Create Account",
                  style: TextStyle(
                      fontFamily: 'Caros1', fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
