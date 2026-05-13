import 'package:chatapp/screens/UsersDetailsScreen.dart';
import 'package:flutter/material.dart';

class Friendsscreen extends StatelessWidget {
  Friendsscreen({super.key});

  List<Map<String, dynamic>> Data = [
    {
      "Name": "Hamza Mohamed",
      "subtitle": "A7A",
      "Image": "images/i.jpg",
      "Color": Colors.cyan,
      "Message": "3",
      "Phone Number": "01155289508",
      "Email": "Hamzmo2117@gmail.com",
      "subname": "@Hamzmo2117",
      "adress": "AlAtor 1 Altalbia , Giza"
    },
    {
      "Name": "Maria Fathy",
      "subtitle": "Halla Wallah",
      "Image": "images/7c6c087951cf2d3486cea41ba7030cb7.png",
      "Color": Colors.yellow,
      "Message": "2",
      "Phone Number": "0155239508",
      "Email": "Maria2323@gmail.com",
      "subname": "@Marriia2323",
      "adress": "Ain Shams ,Cairo"
    },
    {
      "Name": "Amr Basha",
      "subtitle": "Matege ??",
      "Image": "images/12c146bf7af98f7c74770e9780f4781e.jpeg",
      "Color": Colors.cyan,
      "Message": "1",
      "Phone Number": "01287906522",
      "Email": "Amr1907@gmail.com",
      "subname": "@Amr1907",
      "adress": "kafr Tarmos , Giza"
    },
    {
      "Name": "Emad Ramy",
      "subtitle": "Kolo Mouani",
      "Image": "images/330ef3c9a9f835c2062a5bbc5218aa15.png",
      "Color": Colors.brown,
      "Message": "1",
      "Phone Number": "0167890822",
      "Email": "Emad5555@gmail.com",
      "subname": "@Emad5555",
      "adress": "Banha Alasal , Banha"
    },
    {
      "Name": "Mazen Mohamed",
      "subtitle": "What ????",
      "Image": "images/Messi.webp",
      "Color": Colors.blue,
      "Message": "4",
      "Phone Number": "01177229930",
      "Email": "Mazen1231@gmail.com",
      "subname": "@Mazen1231",
      "adress": "Aljantor , Albehara"
    },
    {
      "Name": "Hazem Yasser",
      "subtitle": "Visca Barca",
      "Image": "images/c74d6ae337f4d1c0eb498e23bbce4997.png",
      "Color": Colors.red,
      "Message": "2",
      "Phone Number": "016766785",
      "Email": "Hazem8899@gmail.com",
      "subname": "@Hazem8899",
      "adress": "Kolait AlBanat , Madint Masr"
    },
    {
      "Name": "Fathy Mohamed",
      "subtitle": "Halla Wallah",
      "Image": "images/faefc6d1fa8ba42aa093891be0d28afc.jpeg",
      "Color": Colors.green,
      "Message": "9",
      "Phone Number": "01945271888",
      "Email": "Fathy5454@gmail.com",
      "subname": "@Fathy5454",
      "adress": "AlTwabeq , Giza"
    },
    {
      "Name": "Ramy Sabri",
      "subtitle": "singer",
      "Image": "images/906c952085307b6af6e1051a901bdb02.png",
      "Color": Colors.cyan,
      "Message": "+99",
      "Phone Number": "012390111",
      "Email": "Ramy0101@gmail.com",
      "subname": "@Ramy0101",
      "adress": "Aswan ,Egypt"
    }
  ];

  List colors = [
    Colors.yellow,
    Colors.brown,
    Colors.blue,
    Colors.red,
    Colors.green,
    Colors.cyan
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filteredData =
        Data.where((friend) => friend["Name"] != "Hamza Mohamed").toList();

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.white, width: 2),
                          borderRadius: BorderRadius.circular(40)),
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.search,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                    Text(
                      "Home",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: "Caros1",
                        fontSize: 25,
                      ),
                    ),
                    MaterialButton(
                      minWidth: 100,
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => Usersdetailsscreen(
                            adress: Data[0]["adress"],
                            email: Data[0]["Email"],
                            image: Data[0]["Image"],
                            name: Data[0]["Name"],
                            phonenumber: Data[0]["Phone Number"],
                            subname: Data[0]["subname"],
                            color: Data[0]["Color"],
                            numofcount: Data.length,
                          ),
                        ));
                      },
                      child: Container(
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            "images/i.jpg",
                            fit: BoxFit.cover,
                            height: 44,
                            width: 44,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40),
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: Data.length,
                  itemBuilder: (context, index) {
                    return MaterialButton(
                      minWidth: 50,
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => Usersdetailsscreen(
                            adress: Data[index]["adress"],
                            email: Data[index]["Email"],
                            image: Data[index]["Image"],
                            name: Data[index]["Name"],
                            phonenumber: Data[index]["Phone Number"],
                            subname: Data[index]["subname"],
                            color: Data[index]["Color"],
                            numofcount: Data.length,
                          ),
                        ));
                      },
                      child: Column(
                        children: [
                          Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: Colors.black,
                              border: Border.all(
                                  color: Data[index]["Color"], width: 2),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Data[index]["Color"],
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: ClipOval(
                                child: Image.asset(
                                  Data[index]["Image"],
                                  fit: BoxFit.cover,
                                  height: 58,
                                  width: 58,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Text(
                            Data[index]["Name"],
                            style: TextStyle(
                                color: Colors.white, fontFamily: "Caros1"),
                          )
                        ],
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 50),
              Container(
                height: 700,
                width: 600,
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: Column(children: [
                  Center(
                    child: Container(
                      height: 3,
                      width: 30,
                      decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredData.length,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            SizedBox(
                              height: 15,
                            ),
                            MaterialButton(
                              onPressed: () {},
                              child: ListTile(
                                leading: Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.black, width: 2),
                                    color: filteredData[index]["Color"],
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  child: ClipOval(
                                    child: Image.asset(
                                      filteredData[index]["Image"],
                                      fit: BoxFit.cover,
                                      height: 50,
                                      width: 50,
                                    ),
                                  ),
                                ),
                                title: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      filteredData[index]["Name"],
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: "Caros1",
                                      ),
                                    ),
                                    Text("2 min ago",
                                        style: TextStyle(
                                            color: Colors.grey,
                                            fontFamily: "Caros1")),
                                  ],
                                ),
                                subtitle: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      filteredData[index]["subtitle"],
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontFamily: "Caros1",
                                      ),
                                    ),
                                    Container(
                                      height: 30,
                                      width: 30,
                                      decoration: BoxDecoration(
                                          color: Colors.red,
                                          borderRadius:
                                              BorderRadius.circular(40)),
                                      child: Center(
                                        child: Text(
                                          filteredData[index]["Message"],
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 15),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
