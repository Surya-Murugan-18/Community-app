import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
        
          title: Text(""),
          
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20), // Space between sections
            PricingCards(),
          ],
        ),
      ),
    );
  }
}

// Pricing Cards Section
class PricingCards extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal, // Horizontal scrolling
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: <Widget>[
            buildPriceCard(context, "9.99", "month", 'assets/silver.jpg'),
            SizedBox(width: 20),
            buildPriceCard(context, "29.99", "month", 'assets/gold .jpg'),
            SizedBox(width: 20),
            buildPriceCard(context, "49.99", "month", 'assets/platinum.jpg'),
          ],
        ),
      ),
    );
  }

  Widget buildPriceCard(BuildContext context, String price, String duration, String imagePath) {
    return Container(
      width: 300,
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            spreadRadius: 2,
            offset: Offset(0, 4),
          ),
        ],
        image: DecorationImage(
          image: AssetImage(imagePath), // Background image
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Text(
            "\$$price/$duration",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black, // Separate color for price text
            ),
          ),
          SizedBox(height: 20),
          buildFeature(" Voice messages anywhere"),
          buildFeature(" Voice messages anywhere"),
          buildFeature(" Voice messages anywhere"),
          SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white, // White background color
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28.0),
              //  side: BorderSide(color: Colors.black, width: 2), // Black border around button
              ),
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 44),
            ),
            onPressed: () {},
            child: Text(
              "Apply",
              style: TextStyle(
                color: Colors.black, 
                fontWeight: FontWeight.bold, // Added font weight to Apply text
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildFeature(String feature) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(4.0),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black, // Black circle enclosing the tick
            ),
            child: Icon(
              Icons.check,
              size: 16,
              color: Colors.white, // White tick inside the black circle
            ),
          ),
          SizedBox(width: 10),
          Text(
            feature,
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
