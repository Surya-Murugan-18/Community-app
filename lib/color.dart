import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ShopScreen(),
  ));
}

class ShopScreen extends StatefulWidget {
  @override
  _ShopScreenState createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Set scaffold background color to black
      appBar: AppBar(
        backgroundColor: Colors.white, // Set app bar background color to white
        title: Text("", style: TextStyle(color: Colors.black)),
        centerTitle: true,
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: Icon(Icons.menu, color: Colors.black),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.account_circle_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      drawer: Drawer(
        child: Container(
          color: Colors.white,
          child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              UserAccountsDrawerHeader(
                accountName: Text('Profile', style: TextStyle(color: Colors.black)),
                accountEmail: Text('User@gmail.com', style: TextStyle(color: Colors.black)),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.grey,
                  child: Icon(Icons.person, size: 40, color: Colors.white),
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                ),
              ),



 Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search, color: Colors.black),
                    hintText: 'Search...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade200, // Light grey background for the search bar
                  ),
                ),
              ),



              ListTile(
                leading: Icon(Icons.home, color: Colors.black),
                title: Text('Dashboard'),
                onTap: () {},
              ),
              ListTile(
                leading: Icon(Icons.contact_page, color: Colors.black),
                title: Text('Contact'),
                onTap: () {},
              ),
              ListTile(
                leading: Icon(Icons.notifications, color: Colors.black),
                title: Text('Notifications'),
                onTap: () {},
              ),
              ListTile(
                leading: Icon(Icons.settings, color: Colors.black),
                title: Text('Settings'),
                onTap: () {},
              ),
              ListTile(
                leading: Icon(Icons.info, color: Colors.black),
                title: Text('About Us'),
                onTap: () {},
              ),
              ListTile(
                leading: Icon(Icons.logout, color: Colors.black),
                title: Text('Logout'),
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          color: Colors.white, // Set the body background color to white
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [


 // Search Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search here',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.0),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.grey[200],
                    prefixIcon: Icon(Icons.search, color: Colors.black),
                  ),
                ),
              ),


    // Offers Section
              Container(
                padding: EdgeInsets.all(80.0),
                color: Colors.blue[50],
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        "Today's Deal\nOffers%",
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white, backgroundColor: Colors.black, // Text color
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      ),
                      child: Text('Buy it now', style: TextStyle(fontSize: 16)),
                    ),
                  ],
                ),
              ),



          


        

// Dialog Header
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
  child: Container(
    padding: EdgeInsets.all(40),
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 228, 244, 182), // Background color of container
      borderRadius: BorderRadius.circular(20), // Border radius reduced to 20
    ),
    child: Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text("Dialog header", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black)),
            Text("description", style: TextStyle(fontSize: 16, color: Colors.black)),
          ],
        ),
        Positioned(
          bottom: 0, // Align button to the bottom
          right: 0,  // Align button to the right
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white, backgroundColor: Colors.brown, // Text color // Set the button color here
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16), // Increased button size
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12), // Button shape customization
              ),
            ),
            child: Text("Add", style: TextStyle(fontSize: 16), ),
          ),
        ),
      ],
    ),
  ),
),





// News Updates Section with gradient and underline for "View All"
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
  child: Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.yellow, Colors.white], // Gradient from yellow to white
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ),
    ),
    padding: EdgeInsets.all(8.0), // Optional padding inside the container
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "News updates",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black, // Text color set to black
          ),
        ),
        TextButton(
          onPressed: () {},
          child: Text(
            'View All',
            style: TextStyle(
              color: const Color.fromARGB(255, 176, 173, 15), // Golden-brown color for "View All"
              fontSize: 16,
              decoration: TextDecoration.underline, // Underline added to "View All"
            ),
          ),
        ),
      ],
    ),
  ),
),






         // Specific images for news updates
            Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16.0),
  child: SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(
      children: [
        // First Job Offer
        Container(
          margin: EdgeInsets.only(right: 16.0), // Add spacing between items
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.grey[300],
                backgroundImage: AssetImage('assets/news_image_1.png'), // First news image
              ),
              SizedBox(height: 8),
              Text('Job Offer 1', style: TextStyle(fontSize: 14)),
              SizedBox(height: 4), // Add spacing between text and button
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white, backgroundColor: const Color.fromARGB(255, 173, 214, 7), // Text color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: Text('Apply', style: TextStyle(fontSize: 14)),
              ),
            ],
          ),
        ),

        // Second Job Offer
        Container(
          margin: EdgeInsets.only(right: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.grey[300],
                backgroundImage: AssetImage('assets/news_image_2.png'), // Second news image
              ),
              SizedBox(height: 8),
              Text('Job Offer 2', style: TextStyle(fontSize: 14)),
              SizedBox(height: 4),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white, backgroundColor: const Color.fromARGB(255, 173, 214, 7), // Text color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: Text('Apply', style: TextStyle(fontSize: 14)),
              ),
            ],
          ),
        ),

        // Third Job Offer
        Container(
          margin: EdgeInsets.only(right: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.grey[300],
                backgroundImage: AssetImage('assets/news_image_3.png'), // Third news image
              ),
              SizedBox(height: 8),
              Text('Job Offer 3', style: TextStyle(fontSize: 14)),
              SizedBox(height: 4),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white, backgroundColor: const Color.fromARGB(255, 173, 214, 7), // Text color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: Text('Apply', style: TextStyle(fontSize: 14)),
              ),
            ],
          ),
        ),



 Container(
          margin: EdgeInsets.only(right: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.grey[300],
                backgroundImage: AssetImage('assets/news_image_3.png'), // Third news image
              ),
              SizedBox(height: 8),
              Text('Job Offer 4', style: TextStyle(fontSize: 14)),
              SizedBox(height: 4),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white, backgroundColor: const Color.fromARGB(255, 173, 214, 7), // Text color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: Text('Apply', style: TextStyle(fontSize: 14)),
              ),
            ],
          ),
        ),






 Container(
          margin: EdgeInsets.only(right: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.grey[300],
                backgroundImage: AssetImage('assets/news_image_3.png'), // Third news image
              ),
              SizedBox(height: 8),
              Text('Job Offer 5', style: TextStyle(fontSize: 14)),
              SizedBox(height: 4),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white, backgroundColor: const Color.fromARGB(255, 173, 214, 7), // Text color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: Text('Apply', style: TextStyle(fontSize: 14)),
              ),
            ],
          ),
        ),



 Container(
          margin: EdgeInsets.only(right: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.grey[300],
                backgroundImage: AssetImage('assets/news_image_3.png'), // Third news image
              ),
              SizedBox(height: 8),
              Text('Job Offer 6', style: TextStyle(fontSize: 14)),
              SizedBox(height: 4),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white, backgroundColor: const Color.fromARGB(255, 173, 214, 7), // Text color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: Text('Apply', style: TextStyle(fontSize: 14)),
              ),
            ],
          ),
        ),




        // Fourth Job Offer
        Container(
          margin: EdgeInsets.only(right: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.grey[300],
                backgroundImage: AssetImage('assets/news_image_7.png'), // Fourth news image
              ),
              SizedBox(height: 8),
              Text('Job Offer 7', style: TextStyle(fontSize: 14)),
              SizedBox(height: 4),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white, backgroundColor: const Color.fromARGB(255, 173, 214, 7), // Text color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: Text('Apply', style: TextStyle(fontSize: 14)),
              ),
            ],
          ),
        ),
      ],
    ),
  ),
),












// Shops Section with gradient background and underline for "View All"
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
  child: Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.yellow, Colors.white], // Gradient from yellow to white
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ),
    ),
    padding: EdgeInsets.all(8.0), // Padding inside the container
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Shops",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black, // Text color set to black
          ),
        ),
        TextButton(
          onPressed: () {},
          child: Text(
            'View All',
            style: TextStyle(
              color: const Color.fromARGB(255, 176, 173, 15), // Golden-brown color for "View All"
              fontSize: 16,
              decoration: TextDecoration.underline, // Underline added to "View All"
            ),
          ),
        ),
      ],
    ),
  ),
),
           










              ShopList(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(

        selectedItemColor: Colors.white, // Set selected icon and text color to white
        unselectedItemColor: Colors.white, // Set unselected icon and text color to white
        currentIndex: _selectedIndex,
       // onTap: (index) {
          // No navigation functionality implemented
      //    setState(() {
        //    _selectedIndex = index;
        //  });
       // },
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            backgroundColor: Colors.black,
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.article),
            label: 'Blog',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'Account',
          ),
        ],
        showUnselectedLabels: true,
      ),
    );
  }
}






// Shop List Widget
class ShopList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ShopCard(
          avatarImagePath: 'assets/logo .jpg',
          imagePath: 'assets/shop_image_1.png',
          shopName: "Shop Name 1",
          description: "               Few lines about the shop.",
          rating: 4.9,
          buttonText: "Book Now",
          buttonColor: Color.fromARGB(255, 194, 242, 140),
          gradientColors: [Colors.white, Color.fromARGB(255, 236, 233, 233)],
        ),
        ShopCard(
          avatarImagePath: 'assets/member .jpg',
          imagePath: 'assets/shop_image_1.png',
          shopName: "Shop Name 2",
          description: "               Few lines about the shop.",
          rating: 4.9,
          buttonText: "Order Now",
          buttonColor: Color.fromARGB(255, 241, 219, 16),
          gradientColors: [Colors.orangeAccent, Color.fromARGB(255, 242, 242, 126)],
        ),
         ShopCard(
            avatarImagePath: 'assets/partner .jpg', // Circular avatar image
            imagePath: 'assets/shop_image_1.png', // Local asset image
            shopName: "Shop Name 3",
            description: "              Few lines about the shop.",
            rating: 4.9,
            buttonText: "Order Now",
            buttonColor: const Color.fromARGB(255, 245, 221, 10),
            gradientColors: [const Color(0xFFB0B0B0), const Color(0xFF7D7D7D)], // Dark Platinum gradient
          ),
      ],
    );
  }
}

// Individual Shop Card Widget
class ShopCard extends StatelessWidget {
  final String avatarImagePath;
  final String imagePath;
  final String shopName;
  final String description;
  final double rating;
  final String buttonText;
  final Color buttonColor;
  final List<Color> gradientColors;

  ShopCard({
    required this.avatarImagePath,
    required this.imagePath,
    required this.shopName,
    required this.description,
    required this.rating,
    required this.buttonText,
    required this.buttonColor,
    required this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Row(
        children: [
          Container(
            height: 140,
            width: 140,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundImage: AssetImage(avatarImagePath),
                      ),
                      SizedBox(width: 8),
                      Text(
                        shopName,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.yellow[700], size: 20),
                          SizedBox(width: 4),
                          Text(
                            rating.toString(),
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: buttonColor,
                          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        ),
                        child: Text(
                          buttonText,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
