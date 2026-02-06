import 'package:flutter/material.dart';

class whatsapp extends StatelessWidget {
  const whatsapp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      // AppBar
      appBar: AppBar(
        backgroundColor: Color(0xff075E54),
        title:  Text(
          "WhatsApp",
          style: TextStyle(fontSize: 22),
        ),
        actions: [
          Icon(Icons.search),
          SizedBox(width: 15),
          Icon(Icons.more_vert),
          SizedBox(width: 10),
        ],
      ),

      body: Column(
        children: [
           SizedBox(height: 10),

          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding:  EdgeInsets.symmetric(horizontal: 10),
              children: [
                filterContainer("All"),
                filterContainer("Unread"),
                filterContainer("Groups"),
                filterContainer("Friends"),
                filterContainer("Collage"),
                filterContainer("Family"),
              ],
            ),
          ),

          SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              itemCount: 12,
              itemBuilder: (context, index) {
                return chatItem();
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor:  Color(0xff25D366),
        onPressed: () {},
        child:  Icon(Icons.chat),
      ),
    );
  }

  Widget filterContainer(String text) {
    return Container(
      margin:  EdgeInsets.symmetric(horizontal: 5),
      padding:  EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(
        text,
        style:  TextStyle(fontSize: 14),
      ),
    );
  }

  Widget chatItem() {
    return ListTile(
      leading:  CircleAvatar(
        radius: 25,
        backgroundImage: AssetImage(
          "assets/images/pfp.jpg",
        ),
      ),
      title:  Text(
        "Alya Mohamed",
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle:  Text(
        "Hello!!",
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing:  Text(
        "10:30 PM",
        style: TextStyle(fontSize: 12, color: Colors.grey),
      ),
    );
  }
}
