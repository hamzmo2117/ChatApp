import 'package:flutter/material.dart';

class Chatscreen extends StatefulWidget {
  final String name;
  final String image;
  final Color color;

  Chatscreen({required this.image, required this.name, required this.color});

  @override
  _ChatscreenState createState() => _ChatscreenState();
}

class _ChatscreenState extends State<Chatscreen> {
  TextEditingController messageController = TextEditingController();

  List<String> messages = [];
  List<String> messagestime = [];

  void sendMessage(String message) {
    setState(() {
      messages.add(message);
      print(messages);
    });
  }

  String formatTime(DateTime time) {
    String hour = time.hour.toString().padLeft(2, '0'); // Ensures two digits
    String minute = time.minute.toString().padLeft(2, '0');
    return "$hour:$minute";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shadowColor: Colors.black,
        title: Row(
          children: [
            Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                  color: widget.color, borderRadius: BorderRadius.circular(40)),
              child: ClipOval(
                child: Image.asset(
                  widget.image,
                  height: 44,
                  width: 44,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 10),
            Text(
              widget.name,
              style: TextStyle(
                  fontFamily: "Caros1", color: Colors.black, fontSize: 16),
            ),
          ],
        ),
      ),
      bottomSheet: Container(
        height: 90,
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 30),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Color.fromARGB(255, 223, 225, 225),
                ),
                height: 50,
                width: 300,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: messageController,
                    decoration: InputDecoration(
                      hintText: "Write your message",
                      hintStyle: TextStyle(fontFamily: "circular-std"),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 10),
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                color: Colors.white,
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: Center(
                child: IconButton(
                  onPressed: () {
                    if (messageController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text('Please enter a message'),
                      ));
                    } else {
                      setState(() {
                        DateTime clock = DateTime.now();
                        String formattedTime = formatTime(clock);
                        messages.add(messageController.text);
                        messagestime.add(formattedTime);
                      });
                      messageController.clear();
                    }
                  },
                  icon: Icon(Icons.arrow_upward),
                ),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(
                      left: 190, bottom: 5, top: 5, right: 20),
                  child: Container(
                    height: 45,
                    decoration: BoxDecoration(
                        color: Color(0xFF20A090),
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10),
                            bottomLeft: Radius.circular(10),
                            bottomRight: Radius.circular(10))),
                    child: ListTile(
                      title: Text(
                        messages[index],
                        style: TextStyle(
                            fontFamily: "Caros1",
                            fontSize: 12,
                            color: Colors.white),
                      ),
                      trailing: Text(
                        messagestime[index],
                        style: TextStyle(
                            fontFamily: "Caros1",
                            fontSize: 12,
                            color: Colors.white),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
