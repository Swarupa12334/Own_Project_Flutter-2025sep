import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'FoodItemsScreen.dart';

class Reservescreen extends StatefulWidget {
  const Reservescreen({super.key});

  @override
  State<Reservescreen> createState() => _ReservescreenState();
}

class _ReservescreenState extends State<Reservescreen> {
  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> restaurants = [
      {'image': 'assets/images/Frame1.png'},
      {'image': 'assets/images/Frame2.png'},
      {'image': 'assets/images/Frame3.png'},
    ];

    return Scaffold(
      backgroundColor: Colors.white, // ✅ This fixes the black background
      body: SingleChildScrollView(
      child:Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Text(
            "YOU CAN CHECK IN RIGHT NOW!",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 160, // card height
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: restaurants.length,
            itemBuilder: (context, index) {
              final restaurant = restaurants[index];
              return Container(
                width: 150,
                margin: const EdgeInsets.only(right: 15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                      child: Image.asset(
                        restaurant['image']!,
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        _buildNearbyRestaurants(context),
      ],
    ),
      ),
    );
  }
}

Widget _buildNearbyRestaurants(BuildContext context) {
  final List<Map<String, String>> restaurants = [
    {'image': 'assets/images/Group.png'},
    {'image': 'assets/images/Group.png'},
  ];

  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Nearby Restaurants',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        Text(
          "112 Reservations Available",
          style: TextStyle(color: const Color(0x450E1327)),
        ),
        const SizedBox(height: 5),
        Column(
          children:
              restaurants.map((r) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Reservescreen(),
                      ),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
                      child: Image.asset(
                        r['image']!,
                        height: 195,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                );
              }).toList(),
        ),
    GestureDetector(
      onTap: () {
        // 👇 Navigate to the next screen
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => RestaurantDetailScreen()), // replace with your screen
        );
      },
      child: Container(
          width: MediaQuery.of(context).size.width,
          height: 60,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF28176C), // start color
                Color(0xFF4220CA), // end color
              ],
              begin: Alignment.topLeft, // gradient start
              end: Alignment.bottomRight, // gradient end
            ), // optional
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 10,right: 10), // you can adjust the value
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Upcoming Reservation | Today, PM 7:00",
                      style: TextStyle(color: Color(0xFFA3ACB7)),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: Colors.white, // white box background
                        borderRadius: BorderRadius.circular(8), // rounded corners
                      ),
                      child: const Icon(
                        Icons.arrow_forward_ios, // right arrow icon
                        color: Color(0xFF28176C), // arrow color (matches your gradient theme)
                        size: 16,
                      ),
                    ),
                    ),


                  ],
                ),
                Text(
                  "Alla Prima",
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ],
            ),
          )

        ),
    ),
      ],

    ),
  );
}
