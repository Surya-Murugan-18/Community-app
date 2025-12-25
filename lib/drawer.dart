import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sidebar Menu',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white, // Set the scaffold background color to white
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sidebar Menu Example'),
        backgroundColor: Colors.white, // White background for the AppBar
        elevation: 0, // Optional: remove shadow from AppBar
        iconTheme: IconThemeData(color: Colors.black), // Set the icon color to black
        titleTextStyle: TextStyle(color: Colors.black, fontSize: 20), // Set title color to black
      ),
      drawer: Drawer(
        child: Container(
          color: Colors.white, // Set the entire drawer background color to white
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
                  color: Colors.white, // White background for the header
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
                title: Text('   Dashboard'),
                onTap: () {
                  // Handle navigation to Dashboard
                },
              ),
              ListTile(
                leading: Icon(Icons.contact_page, color: Colors.black),
                title: Text('   Contact'),
                onTap: () {
                  // Handle navigation to Contact
                },
              ),
              ListTile(
                leading: Icon(Icons.notifications, color: Colors.black),
                title: Text('   Notifications'),
                onTap: () {
                  // Handle navigation to Notifications
                },
              ),
              ListTile(
                leading: Icon(Icons.settings, color: Colors.black),
                title: Text('   Settings'),
                onTap: () {
                  // Handle navigation to Settings
                },
              ),
              ListTile(
                leading: Icon(Icons.info, color: Colors.black),
                title: Text('   About Us'),
                onTap: () {
                  // Handle navigation to About Us
                },
              ),
              ListTile(
                leading: Icon(Icons.logout, color: Colors.black),
                title: Text('   Logout   '),
                onTap: () {
                  // Handle logout action
                },
              ),
            ],
          ),
        ),
      ),
      body: Center(
        child: Text('Main Content Area', style: TextStyle(color: Colors.black)),
      ),
    );
  }
}
