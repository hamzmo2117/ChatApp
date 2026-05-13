import 'package:chatapp/screens/ChatScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Usersdetailsscreen extends StatelessWidget {
  final String image;
  final String name;
  final String email;
  final String subname;
  final String phonenumber;
  final String adress;
  final int numofcount;
  final Color color;

  Usersdetailsscreen(
      {required this.image,
      required this.name,
      required this.email,
      required this.subname,
      required this.phonenumber,
      required this.adress,
      required this.numofcount,
      required this.color});

  List<String> images = [
    "images/7c6c087951cf2d3486cea41ba7030cb7.png",
    "images/12c146bf7af98f7c74770e9780f4781e.jpeg",
    "images/330ef3c9a9f835c2062a5bbc5218aa15.png",
    "images/906c952085307b6af6e1051a901bdb02.png",
    "images/c74d6ae337f4d1c0eb498e23bbce4997.png",
    "images/faefc6d1fa8ba42aa093891be0d28afc.jpeg",
    "images/Messi.webp"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                border: Border.all(color: Colors.white, width: 2),
                color: color,
              ),
              child: ClipOval(
                child: Image.asset(
                  image,
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 10),
            ListTile(
              title: Center(
                child: Text(
                  name,
                  style: TextStyle(
                      fontFamily: "Caros1", color: Colors.white, fontSize: 24),
                ),
              ),
              subtitle: Center(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    subname,
                    style: TextStyle(
                        fontFamily: "Caros1", color: Colors.grey, fontSize: 16),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  SizedBox(
                    width: 40,
                  ),
                  Iconuser(
                    Iconuser1: Icons.sms_outlined,
                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) =>
                            Chatscreen(image: image, name: name, color: color),
                      ));
                    },
                  ),
                  SizedBox(
                    width: 30,
                  ),
                  Iconuser(
                    Iconuser1: Icons.videocam_outlined,
                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) =>
                            Chatscreen(image: image, name: name, color: color),
                      ));
                    },
                  ),
                  SizedBox(
                    width: 30,
                  ),
                  Iconuser(
                    Iconuser1: Icons.call_outlined,
                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) =>
                            Chatscreen(image: image, name: name, color: color),
                      ));
                    },
                  ),
                  SizedBox(
                    width: 30,
                  ),
                  Iconuser(
                    Iconuser1: Icons.info_outline,
                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) =>
                            Chatscreen(image: image, name: name, color: color),
                      ));
                    },
                  )
                ],
              ),
            ),
            SizedBox(height: 50),
            Container(
              height: 450,
              width: 600,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Title(Title1: "Display Name"),
                  Subtitle(Subtitle1: name),
                  Title(Title1: "ُEmail Address"),
                  Subtitle(Subtitle1: email),
                  Title(Title1: "ُAddress"),
                  Subtitle(Subtitle1: adress),
                  Title(Title1: "Phone Number"),
                  Subtitle(Subtitle1: phonenumber),
                  Title(Title1: "Media Share"),
                  Padding(
                    padding: const EdgeInsets.only(left: 30),
                    child: Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 100,
                            child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: images.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      clipBehavior: Clip.antiAlias,
                                      decoration: BoxDecoration(
                                          // border: Border.all(
                                          //     color: Colors.black, width: 5),
                                          color: color,
                                          borderRadius:
                                              BorderRadius.circular(29)),
                                      child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(23),
                                          child: Image.asset(images[index])),
                                    ),
                                  );
                                }),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Title extends StatelessWidget {
  String Title1;
  Title({required this.Title1});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, left: 30),
      child: Text(
        Title1,
        style:
            TextStyle(fontFamily: "Caros1", color: Colors.grey, fontSize: 14),
      ),
    );
  }
}

class Subtitle extends StatelessWidget {
  String Subtitle1;
  Subtitle({required this.Subtitle1});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 32),
      child: Text(
        Subtitle1,
        style:
            TextStyle(fontFamily: "Caros1", color: Colors.black, fontSize: 18),
      ),
    );
  }
}

class Iconuser extends StatelessWidget {
  IconData Iconuser1;
  Function()? onPressed;

  Iconuser({required this.Iconuser1, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFF051D13),
        borderRadius: BorderRadius.circular(40),
      ),
      child: IconButton(
        icon: Icon(
          Iconuser1,
          color: Colors.white,
        ),
        onPressed: onPressed,
      ),
    );
  }
}
