import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

     body: SafeArea(
  child: ListView(
    children: [

            // TOP BAR
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [

                  // Back Button Container
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                        )
                      ],
                    ),
                    child: Icon(Icons.arrow_back),
                  ),

                  SizedBox(width: 10),

                  Text(
                    "Details",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            // STACK IMAGE SECTION
           // STACK IMAGE SECTION
Stack(
  clipBehavior: Clip.none,
  children: [

    // Background Container
    Container(
      height: 200,
      margin: EdgeInsets.symmetric(horizontal: 16),

      decoration: BoxDecoration(
        color: Colors.orange[200],
        borderRadius: BorderRadius.circular(25),
      ),
    ),

    // ❤️ Heart Icon (LEFT SIDE)
    Positioned(
      bottom: 15,
      right: 30,
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 5)
          ],
        ),
        child: Icon(Icons.favorite, color: Colors.red),
      ),
    ),

    // Pizza Image
    Positioned(
      top: -40,
      left: 0,
      right: 0,
      child: Center(
        child: Image.asset(
          'assets/download.png',
          height: 220,
          width: 210,
          fit: BoxFit.cover,
        ),
      ),
    ),
  ],
),
SizedBox(height: 20),

// 🚜 NEW CONTAINER (tractor + icon)
Container(
  margin: EdgeInsets.symmetric(horizontal: 16),
  padding: EdgeInsets.all(12),

  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.black12,
        blurRadius: 6,
      )
    ],
  ),

  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [

      // Tractor + Text
      Row(
        children: [
          Icon(Icons.agriculture, color: Colors.orange),
          SizedBox(width: 10),
          Text(
            "Fresh from Farm",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),

      // Right Icon
      Icon(Icons.arrow_forward_ios, size: 18)
    ],
  ),
),
            SizedBox(height: 40),

            // CONTENT
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "Pizza Calzone European",
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Topped with tomato sauce, cheese & fresh ingredients",
                    style: TextStyle(color: Colors.grey),
                  ),

                  SizedBox(height: 15),

                  // INFO ROW
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange),
                      SizedBox(width: 5),
                      Text("4.7"),

                      SizedBox(width: 20),

                      Icon(Icons.delivery_dining, color: Colors.orange),
                      SizedBox(width: 5),
                      Text("Free"),

                      SizedBox(width: 20),

                      Icon(Icons.access_time, color: Colors.orange),
                      SizedBox(width: 5),
                      Text("20 min"),
                    ],
                  ),

                  SizedBox(height: 20),

                  // SIZE
                  Text("SIZE",
                      style: TextStyle(fontWeight: FontWeight.bold)),

                  SizedBox(height: 10),

                  Row(
                    children: [
                      sizeBox("10\"", false),
                      sizeBox("14\"", true),
                      sizeBox("16\"", false),
                    ],
                  ),

                  SizedBox(height: 20),

                  // INGREDIENTS
                  Text("INGREDIENTS",
                      style: TextStyle(fontWeight: FontWeight.bold)),

                  SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ingredient(Icons.local_pizza),
                      ingredient(Icons.emoji_food_beverage),
                      ingredient(Icons.set_meal),
                      ingredient(Icons.grass),
                      ingredient(Icons.local_dining),
                    ],
                  ),
                ],
              ),
            ),
 SizedBox(height: 15),
            Spacer(),

            // BOTTOM CONTAINER (TOP CURVED)
            Container(
              height: 90,
              width: double.infinity,

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(40),
                ),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                  )
                ],
              ),

              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Text(
                      "\$32",
                      style: TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold),
                    ),

                    // COUNTER
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(30),
                      ),

                      child: Row(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon:
                                Icon(Icons.remove, color: Colors.white),
                          ),

                          Text("2",
                              style: TextStyle(color: Colors.white)),

                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.add, color: Colors.white),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  // SIZE BOX
  Widget sizeBox(String text, bool selected) {
    return Container(
      margin: EdgeInsets.only(right: 10),
      height: 40,
      width: 60,

      decoration: BoxDecoration(
        color: selected ? Colors.orange : Colors.grey[300],
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4)
        ],
      ),

      child: Center(
        child: Text(
          text,
          style: TextStyle(
              color: selected ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // INGREDIENT ICON
  Widget ingredient(IconData icon) {
    return Container(
      height: 50,
      width: 50,

      decoration: BoxDecoration(
        color: Colors.orange[100],
        shape: BoxShape.circle,
      ),

      child: Icon(icon, color: Colors.orange),
    );
  }
}