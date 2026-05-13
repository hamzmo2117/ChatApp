import 'package:chatapp/screens/LogScreen.dart';
import 'package:chatapp/screens/SigninScreen.dart';
import 'package:flutter/material.dart';

class Signorlogscreen extends StatefulWidget {
  const Signorlogscreen({super.key});

  @override
  State<Signorlogscreen> createState() => _SignorlogscreenState();
}

class _SignorlogscreenState extends State<Signorlogscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("images/Group 477.png"),
            SizedBox(
              width: 10,
            ),
            Text(
              "Chatbox",
              style: TextStyle(
                  fontFamily: "circular-std",
                  color: Colors.white,
                  fontSize: 18),
            )
          ],
        ),
      ),
      body: ListView(
        children: [
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: EdgeInsets.only(left: 24),
            child: Text(
              "Connect friends easily & quickly",
              style: TextStyle(
                  fontFamily: "Caros1", fontSize: 60, color: Colors.white),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 24, top: 10),
            child: Text(
              "Our chat app is the perfect way to stay connected with friends and family.",
              style: TextStyle(
                  fontFamily: "circular-std",
                  color: Colors.white,
                  fontSize: 18),
            ),
          ),
          SizedBox(
            height: 140,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15, right: 15),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: MaterialButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(MaterialPageRoute(
                    builder: (context) => Signinscreen(),
                  ));
                },
                child: Text(
                  "Sign up withn mail",
                  style: TextStyle(
                      fontFamily: 'Caros1', fontSize: 16, color: Colors.black),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 18,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Existing account ?",
                style: TextStyle(color: Colors.grey),
              ),
              MaterialButton(
                minWidth: 5,
                onPressed: () {
                  Navigator.of(context).pushReplacement(MaterialPageRoute(
                    builder: (context) => Logscreen(),
                  ));
                },
                child: Text(
                  "Login",
                  style: TextStyle(color: Colors.white),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
