import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Payment UI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: PaymentScreen(),
    );
  }
}

class PaymentScreen extends StatefulWidget {
  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String selectedPaymentMethod = 'Credit Card';
  bool showCardOptions = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Payment',
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundColor: Colors.grey[300],
              child: Icon(Icons.help_outline, color: Colors.black),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '₹2000/month',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              _buildTickWithText('Voice messages anywhere'),
              SizedBox(height: 12),
              _buildTickWithText('Voice messages anywhere'),
              SizedBox(height: 12),
              _buildTickWithText('Voice messages anywhere'),
              SizedBox(height: 20),
              _buildLabelText('Email'),
              SizedBox(height: 10),
              _buildTextFieldContainer('Enter your email'),
              SizedBox(height: 20),
              _buildLabelText('Phone Number'),
              SizedBox(height: 10),
              _buildTextFieldContainer('Enter phone number'),
              SizedBox(height: 20),
              _buildLabelText('Payment Method'),
              SizedBox(height: 10),
              _buildSingleBoxCreditDebitSelection(), // Updated card selection
              SizedBox(height: 20),
              _buildLabelText('Credit/Debit Card Details'),
              SizedBox(height: 10),
              _buildSingleBoxCardDetailsSection(), // Updated card details section
              SizedBox(height: 20),
              _buildLabelText('Net Banking Details'),
              SizedBox(height: 10),
              _buildSingleBoxNetBankingDetailsSection(), // Updated net banking details section
              SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.black,
                    backgroundColor: Colors.yellow,
                    padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text('Submit'),
                ),
              ),
              SizedBox(height: 20),
              _buildUnderlineWithText('OR'),
              SizedBox(height: 20),
              _buildLabelText('UPI Details'),
              SizedBox(height: 10),
              _buildLabelText('UPI ID'),
              SizedBox(height: 10),
              _buildTextFieldContainer('Enter UPI ID'),
              SizedBox(height: 20),
              _buildPaymentOption('Apple Pay', Icons.apple, 'Apple Pay'),
              SizedBox(height: 10),
              _buildPaymentOption('Google Pay', Icons.android, 'Google Pay'),
              SizedBox(height: 10),
              _buildPaymentOption('PhonePe', Icons.phone_android, 'PhonePe'),
              SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.black,
                    backgroundColor: Colors.yellow,
                    padding: EdgeInsets.symmetric(horizontal: 100, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text('Proceed with Payment'),
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: Container(
                  height: 12,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTickWithText(String text) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: Colors.black,
          child: Icon(Icons.check, color: Colors.white),
          radius: 12,
        ),
        SizedBox(width: 10),
        Text(
          text,
          style: TextStyle(color: Colors.black, fontSize: 16),
        ),
      ],
    );
  }

  Widget _buildLabelText(String text) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    );
  }

  Widget _buildTextFieldContainer(String hintText) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.grey),
          border: InputBorder.none,
        ),
      ),
    );
  }

  // Single rectangular box to select Credit/Debit Card options
  Widget _buildSingleBoxCreditDebitSelection() {
    return GestureDetector(
      onTap: () {
        setState(() {
          showCardOptions = !showCardOptions;
        });
      },
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.black),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              selectedPaymentMethod,
              style: TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.bold),
            ),
            if (showCardOptions) ...[
              Divider(color: Colors.grey),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedPaymentMethod = 'Credit Card';
                    showCardOptions = false;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text('Credit Card'),
                ),
              ),
              Divider(color: Colors.grey),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedPaymentMethod = 'Debit Card';
                    showCardOptions = false;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text('Debit Card'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // Single box for card details separated by grey lines
  Widget _buildSingleBoxCardDetailsSection() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          _buildTextField('Card Number', Icons.credit_card),
          Divider(color: Colors.grey),
          _buildTextField('Expiration Date', Icons.date_range),
        ],
      ),
    );
  }

  Widget _buildSingleBoxNetBankingDetailsSection() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          _buildTextField('Bank Account Number', Icons.account_balance),
          Divider(color: Colors.grey),
          _buildTextField('Bank Name', Icons.account_balance_wallet),
          Divider(color: Colors.grey),
          _buildTextField('IFSC Code', Icons.code),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: Colors.black),
        SizedBox(width: 10),
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: label,
              border: InputBorder.none,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUnderlineWithText(String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Divider(
            color: Colors.grey,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            text,
            style: TextStyle(color: Colors.grey),
          ),
        ),
        Expanded(
          child: Divider(
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentOption(String label, IconData icon, String method) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.black),
          SizedBox(width: 10),
          Expanded(
            child: Center(
              child: Text(
                method,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
