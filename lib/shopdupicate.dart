import 'package:flutter/material.dart';



import 'dart:async';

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
      backgroundColor: Colors.white, 
      appBar: AppBar(
        backgroundColor: Colors.white, 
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
        // User Header with Profile, Star Icon, and Email
        Container(
          padding: EdgeInsets.only(left: 16, top: 32, bottom: 16),
          color: Colors.white,
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.grey,
                radius: 30,
                child: Icon(Icons.person, size: 40, color: Colors.white),
              ),
              SizedBox(width: 16), // Spacing between avatar and text
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Profile',
                        style: TextStyle(color: Colors.black, fontSize: 16),
                      ),
                      SizedBox(width: 4), // Space between Profile text and star icon
                      Icon(
                        Icons.diamond_rounded,
                       color: const Color.fromARGB(255, 165, 124, 1), // Premium symbol color (gold/amber)
                        size: 20,
                      ),
                    ],
                  ),
                  SizedBox(height: 4), // Space between Profile row and email
                  Text(
                    'User@gmail.com',
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Search bar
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
              fillColor: Colors.grey.shade200,
            ),
          ),
        ),

        // Menu options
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
          color: Colors.white, 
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

//offers section starting 
  
  SizedBox(height: 0), // Adding space between the shop cards and offers section
        OfferSection(), // The newly added offers section




SizedBox(height: 0), // Space between sections
            PricingCards(),




        

// Dialog Header
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
  child: Container(
    padding: EdgeInsets.all(40),
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 228, 244, 182), 
      borderRadius: BorderRadius.circular(20), 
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
          bottom: 0, 
          right: 0,  
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white, backgroundColor: Colors.brown, 
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16), 
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12), 
              ),
            ),
            child: Text("Add", style: TextStyle(fontSize: 16), ),
          ),
        ),
      ],
    ),
  ),
),



               


// News Updates Section with  "View All"
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
  child: Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.yellow, Colors.white], 
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ),
    ),
    padding: EdgeInsets.all(8.0), 
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "News updates",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black, 
          ),
        ),
        TextButton(
          onPressed: () {},
          child: Text(
            'View All',
            style: TextStyle(
              color: const Color.fromARGB(255, 176, 173, 15), 
              fontSize: 16,
              decoration: TextDecoration.underline, 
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
          margin: EdgeInsets.only(right: 16.0), 
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.grey[300],
                backgroundImage: AssetImage('assets/partner .jpg'), 
              ),
              SizedBox(height: 8),
              Text('Job Offer 1', style: TextStyle(fontSize: 14)),
              SizedBox(height: 4), 
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black, backgroundColor: const Color.fromARGB(255, 200, 253, 76), 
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
                backgroundImage: AssetImage('assets/member .jpg'),
              ),
              SizedBox(height: 8),
              Text('Job Offer 2', style: TextStyle(fontSize: 14)),
              SizedBox(height: 4),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black, backgroundColor: const Color.fromARGB(255, 200, 253, 76), 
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
                backgroundImage: AssetImage('assets/logo .jpg'), 
              ),
              SizedBox(height: 8),
              Text('Job Offer 3', style: TextStyle(fontSize: 14)),
              SizedBox(height: 4),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black, backgroundColor: const Color.fromARGB(255, 200, 253, 76), 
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
                backgroundImage: AssetImage('assets/member .jpg'), 
              ),
              SizedBox(height: 8),
              Text('Job Offer 4', style: TextStyle(fontSize: 14)),
              SizedBox(height: 4),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black, backgroundColor: const Color.fromARGB(255, 200, 253, 76),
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
                backgroundImage: AssetImage('assets/partner .jpg'), 
              ),
              SizedBox(height: 8),
              Text('Job Offer 5', style: TextStyle(fontSize: 14)),
              SizedBox(height: 4),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black, backgroundColor: const Color.fromARGB(255, 200, 253, 76), 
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
                backgroundImage: AssetImage('assets/logo .jpg'), 
              ),
              SizedBox(height: 8),
              Text('Job Offer 6', style: TextStyle(fontSize: 14)),
              SizedBox(height: 4),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black, backgroundColor: const Color.fromARGB(255, 200, 253, 76), 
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
                backgroundImage: AssetImage('assets/partner .jpg'), 
              ),
              SizedBox(height: 8),
              Text('Job Offer 7', style: TextStyle(fontSize: 14)),
              SizedBox(height: 4),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black, backgroundColor: const Color.fromARGB(255, 200, 253, 76), 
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








// Shops Section with "View All"
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
  child: Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.yellow, Colors.white], 
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ),
    ),
    padding: EdgeInsets.all(8.0), 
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
              color: const Color.fromARGB(255, 176, 173, 15), 
              fontSize: 16,
              decoration: TextDecoration.underline, 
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
        selectedItemColor: Colors.white, 
        unselectedItemColor: Colors.white, 
        currentIndex: _selectedIndex,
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
          imagePath: 'assets/tea image.jpg',
          shopName: "TEA BRO'S",
          description: "                Premium  brewed  teas ",
          descriptionTextColor: Colors.grey[700], // Color for the description
          rating: 4.6,
          buttonText: "Book Now",
          buttonColor: Color.fromARGB(255, 182, 237, 118),
          backgroundImagePath: 'assets/background_image_1.png',
        ),
        ShopCard(
          avatarImagePath: 'assets/member .jpg',
          imagePath: 'assets/cafe image.jpg',
          shopName: "Cafe  Bliss   ",
          premium: true, // Indicates premium symbol for shop 2
          description: "                 Fresh brews cozy vibes",
          descriptionTextColor: const Color.fromARGB(255, 35, 34, 34),
          rating: 4.9,
          buttonText: "Order Now",
          buttonColor: Color.fromARGB(255, 241, 219, 16),
          backgroundImagePath: 'assets/gold .jpg',
        ),
        ShopCard(
          avatarImagePath: 'assets/partner .jpg',
          imagePath: 'assets/warm image.jpg',
          shopName: " Warm  Delights   ",
          premium: true, // Indicates premium symbol for shop 3
          description: "                Comfort food  warm flavors",
          descriptionTextColor: Colors.white,
          rating: 4.8,
          buttonText: "Order Now",
          buttonColor: const Color.fromARGB(255, 245, 221, 10),
          backgroundImagePath: 'assets/platinum.jpg',
        ),
      ],
    );
  }
}






class ShopCard extends StatelessWidget {
  final String avatarImagePath;
  final String imagePath;
  final String shopName;
  final bool premium; // For premium symbol
  final String description;
  final Color? descriptionTextColor; // Color for the description text
  final double rating;
  final String buttonText;
  final Color buttonColor;
  final String backgroundImagePath;

  ShopCard({
    required this.avatarImagePath,
    required this.imagePath,
    required this.shopName,
    this.premium = false, // Default is no premium symbol
    required this.description,
    this.descriptionTextColor, // Default color for the description
    required this.rating,
    required this.buttonText,
    required this.buttonColor,
    required this.backgroundImagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Row(
        children: [
          Container(
            height: 140,
            width: 180,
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
                image: DecorationImage(
                  image: AssetImage(backgroundImagePath),
                  fit: BoxFit.cover,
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
                      // Show premium icon if applicable
                      if (premium)
                        Icon(
                          Icons.diamond_rounded, // Or use Icons.crown for a crown symbol
                          color: const Color.fromARGB(255, 165, 124, 1),
                          size: 20,
                        ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14,
                      color: descriptionTextColor ?? Colors.grey[600], // Use custom or default color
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
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8), // Rectangular button
                          ),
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

class ShopCardList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ShopCard(
            avatarImagePath: 'assets/avatar1.png',
            imagePath: 'assets/shop_image1.png',
            shopName: 'Shop One',
            premium: true,
            description: 'This is a shop description.',
            descriptionTextColor: Colors.black,
            rating: 4.5,
            buttonText: 'Visit',
            buttonColor: Colors.blue,
            backgroundImagePath: 'assets/background_image1.png',
          ),
          ShopCard(
            avatarImagePath: 'assets/avatar2.png',
            imagePath: 'assets/shop_image2.png',
            shopName: 'Shop Two',
            premium: false,
            description: 'This is another shop description.',
            descriptionTextColor: Colors.black,
            rating: 4.0,
            buttonText: 'Visit',
            buttonColor: Colors.green,
            backgroundImagePath: 'assets/background_image2.png',
          ),
          // Add more ShopCard widgets here if needed
        ],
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
        borderRadius: BorderRadius.circular(35),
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
          SizedBox(height: 15),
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








// Offers Section (Auto-rotating images with horizontal scroll)
class OfferSection extends StatefulWidget {
  @override
  _OfferSectionState createState() => _OfferSectionState();
}

class _OfferSectionState extends State<OfferSection> {
  int _currentImageIndex = 0;
  late PageController _pageController;
  late Timer _timer;

  final List<String> _offerImages = [
    'assets/iphone.png',
    'assets/washing machine.png',
    'assets/nuts.png',
  ];

  @override
  void initState() {
    super.initState();

    // Initialize the PageController
    _pageController = PageController(initialPage: _currentImageIndex);

    // Start a timer that changes the page every 5 seconds
    _timer = Timer.periodic(Duration(seconds: 5), (Timer timer) {
      if (_currentImageIndex < _offerImages.length - 1) {
        _currentImageIndex++;
      } else {
        _currentImageIndex = 0;
      }

      // Animate to the next page
      _pageController.animateToPage(
        _currentImageIndex,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    // Dispose the controller and timer when the widget is disposed
    _pageController.dispose();
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Offer Section with auto-rotating images
        Container(
          height: 250,
          child: Stack(
            children: [
              PageView.builder(
                controller: _pageController,
                itemCount: _offerImages.length,
                itemBuilder: (context, index) {
                  return Image.asset(
                    _offerImages[index],
                    fit: BoxFit.cover,
                    width: double.infinity,
                  );
                },
              ),
              // Overlay text and button on top of the images
          //    Positioned(
          //      top: 100,
            //    left: 46,
           //     right: 26,
            //    child: Row(
            //      mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //      children: [
              //      Expanded(
              //        child: Text(
              //          "Today's Deal\nOffers%",
               //         style: TextStyle(
              //            fontSize: 24,
              //            fontWeight: FontWeight.bold,
                //          color: Colors.white,
               //           backgroundColor: Colors.black.withOpacity(0.5),
              //          ),
              //        ),
              //      ),
               //     ElevatedButton(
                //      onPressed: () {},
                //      style: ElevatedButton.styleFrom(
                 //       foregroundColor: Colors.white,
                 //       backgroundColor: Colors.black,
                //        shape: RoundedRectangleBorder(
                 //         borderRadius: BorderRadius.circular(30),
                  //      ),
                  //      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                 //     ),
                  //    child: Text(
                  //      'Buy it now',
                    //    style: TextStyle(fontSize: 16),
                    //  ),
                 //   ),
              //    ],
               // ),
            //  ),
            ],
          ),
        ),
        
        // Horizontal Scroll Section for Offers
        Container(
          height: 150,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                OfferCard(imagePath: 'assets/tea image.jpg', offerText: '20% OFF'),
                OfferCard(imagePath: 'assets/warm image.jpg', offerText: '15% OFF'),
                OfferCard(imagePath: 'assets/cafe image.jpg', offerText: '30% OFF'),
                OfferCard(imagePath: 'assets/cafe image.jpg', offerText: '30% OFF'),
                OfferCard(imagePath: 'assets/cafe image.jpg', offerText: '30% OFF'),
                OfferCard(imagePath: 'assets/cafe image.jpg', offerText: '30% OFF'),
                OfferCard(imagePath: 'assets/cafe image.jpg', offerText: '30% OFF'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// Offer Card widget used in the horizontal scroll section
class OfferCard extends StatelessWidget {
  final String imagePath;
  final String offerText;

  OfferCard({required this.imagePath, required this.offerText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 8),
          Text(
            offerText,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}