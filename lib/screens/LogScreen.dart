import 'package:chatapp/screens/FriendsScreen.dart';
import 'package:chatapp/screens/SignorLogScreen.dart';
import 'package:flutter/material.dart';

class Logscreen extends StatelessWidget {
  const Logscreen({super.key});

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
            SizedBox(height: 50),
            Text(
              "Log in to Chatbox",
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
            SizedBox(height: 130),
            Container(
              width: 350,
              child: TextField(
                decoration: InputDecoration(
                    labelText: "Email",
                    labelStyle: TextStyle(
                        color: Color(0xFF24786D), fontFamily: 'Caros1')),
                keyboardType: TextInputType.emailAddress,
              ),
            ),
            SizedBox(height: 30),
            Container(
              width: 350,
              child: TextField(
                obscureText: true,
                obscuringCharacter: "*",
                decoration: InputDecoration(
                    labelText: "Password",
                    labelStyle: TextStyle(
                        color: Color(0xFF24786D), fontFamily: 'Caros1')),
                keyboardType: TextInputType.emailAddress,
                maxLines: 1,
                maxLength: 6,
              ),
            ),
            SizedBox(
              height: 120,
            ),
            Container(
              width: 330,
              decoration: BoxDecoration(
                color: Color(0xFF24786D),
                borderRadius: BorderRadius.circular(16),
              ),
              child: MaterialButton(
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => Friendsscreen()),
                    (Route<dynamic> route) => false,
                  );
                },
                child: Text(
                  "Log in",
                  style: TextStyle(
                      fontFamily: 'Caros1', fontSize: 16, color: Colors.white),
                ),
              ),
            ),
            MaterialButton(
              onPressed: () {},
              child: Text(
                "Forgot Password ?",
                style: TextStyle(
                    color: Color(0xFF24786D),
                    fontSize: 14,
                    fontFamily: 'circular-std'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
