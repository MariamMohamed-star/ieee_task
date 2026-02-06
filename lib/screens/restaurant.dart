import 'package:flutter/material.dart';

class restaurant extends StatelessWidget {
  const restaurant({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0xffFDF4F7),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(),
               SizedBox(height: 20),
              _categories(),
               SizedBox(height: 24),
              _popularDeals(),
               SizedBox(height: 24),
              _nearbyRestaurants(),
               SizedBox(height: 24),
              _recentOrders(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:  [
            Text(
              "Hello, Mariam <3",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.location_on, size: 16, color: Colors.blueGrey),
                SizedBox(width: 4),
                Text("Cairo, Egypt",
                    style: TextStyle(color: Colors.grey)),
              ],
            )
          ],
        ),
         CircleAvatar(
          radius: 22,
          backgroundImage: AssetImage(
              "assets/images/profile.jpg"),
        )
      ],
    );
  }

  Widget _categories() {
    final categories = [
      ("Burger", Icons.lunch_dining),
      ("Pizza", Icons.local_pizza),
      ("Drinks", Icons.local_drink),
      ("Dessert", Icons.donut_large),
      ("BBQ", Icons.outdoor_grill),
      ("Hot Drinks", Icons.local_drink_outlined)
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text("Categories",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
         SizedBox(height: 12),
        SizedBox(
          height: 90,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (_, i) => Column(
              children: [
                Container(
                  height: 56,
                  width: 56,
                  decoration: BoxDecoration(
                    color: Colors.pink.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(categories[i].$2, color: Colors.blueGrey),
                ),
                 SizedBox(height: 6),
                Text(categories[i].$1),
              ],
            ),
            separatorBuilder: (_, __) =>  SizedBox(width: 16),
            itemCount: categories.length,
          ),
        )
      ],
    );
  }

  Widget _popularDeals() {
    final deals = [
      {
        "title": "Lunch Deal",
        "image": "assets/images/lunchDeal.jpg",
      },
      {
        "title": "Family Pack",
        "image": "assets/images/familyPack.jpg",
      },
      {
        "title": "50% OFF",
        "image": "assets/images/50%off.jpg",
      },
      {
        "title": "Morning Breakfast",
        "image": "assets/images/morningBF.jpg",
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text(
          "Popular Deals",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics:  NeverScrollableScrollPhysics(),
          itemCount: deals.length,
          gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.8,
          ),
          itemBuilder: (context, index) {
            return _dealCard(
              deals[index]["title"]!,
              deals[index]["image"]!,
            );
          },
        ),
      ],
    );
  }


  Widget _dealCard(String title, String imagePath) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
      alignment: Alignment.bottomLeft,
      padding: EdgeInsets.all(12),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }


  Widget _nearbyRestaurants() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Nearby Restaurants",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
         SizedBox(height: 12),
        ...List.generate(3, (index) {
          return ListTile(
            contentPadding: EdgeInsets.zero,
            leading:  CircleAvatar(
              backgroundImage: NetworkImage(
                  "assets/images/happyres.jpg"),
            ),
            title: Text("Happy Restaurant ${index + 1}"),
            subtitle:  Text("BBQ • Burger • Fast Food"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.star, color: Colors.blueGrey, size: 18),
                Text("4.5"),
              ],
            ),
          );
        })
      ],
    );
  }

  Widget _recentOrders() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text("Recent Orders",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
         SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _orderCard("Margherita Pizza"),
              _orderCard("Chicken Shawarma"),
            ],
          ),
        )
      ],
    );
  }

  Widget _orderCard(String title) {
    return Container(
      width: 200,
      margin:  EdgeInsets.only(right: 12),
      padding:  EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
              TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Icon(Icons.access_time,size: 18, color: Colors.blueGrey),
           Spacer(),
           Text("Delivered yesterday",
              style: TextStyle(color: Colors.grey)),

        ],
      ),
    );
  }
}