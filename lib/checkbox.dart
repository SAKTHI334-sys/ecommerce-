import 'package:flutter/material.dart';

class CheckoutPage extends StatefulWidget {
  final List cartItems;
  final String totalAmount;

  CheckoutPage({required this.cartItems, required this.totalAmount});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {

  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController();
  final TextEditingController addressCtrl = TextEditingController();
  final TextEditingController pincodeCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          flexibleSpace: Container(
            decoration: BoxDecoration(
                gradient: LinearGradient(colors: [ Colors.black87, Colors.white30
                ],)
            ),
          ),
          title: Center(child: Text("Checkout"))),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// CART ITEMS
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: widget.cartItems.length,
              itemBuilder: (context, index) {
                final item = widget.cartItems[index];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 5),
                  child: ListTile(
                    leading: item['image'] != null
                        ? Container(
                      height: 100,
                        width: 60,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Image.network(item['image'], width: 60, height: 60,
                        fit: BoxFit.fill,))
                        : Icon(Icons.image, size: 50),
                    title: Text(item['title'] ?? "No Title"),
                    subtitle: Text("₹${item['price']} x ${item['quantity']}"),
                    trailing: Text(
                      "₹${(item['price'] ?? 0) * (item['quantity'] ?? 1)}",
                      style: TextStyle(
                      fontSize: 16,fontWeight: FontWeight.bold
                    ),
                    ),
                  ),
                );
              },
            ),

            SizedBox(height: 20),

            /// USER DETAILS FORM
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Shipping Details",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            SizedBox(height: 10),

            TextFormField(
              controller: nameCtrl,
              decoration: InputDecoration(
                labelText: "Full Name",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return "Enter your full name";
                }
                return null;
              },
            ),
            SizedBox(height: 10),

            TextFormField(
              controller: phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: "Phone Number",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return "Enter your phone number";
                } else if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                  return "Enter a valid 10-digit number";
                }
                return null;
              },
            ),
            SizedBox(height: 10),

            TextFormField(
              controller: addressCtrl,
              decoration: InputDecoration(
                labelText: "Full Address",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.home),
              ),
              maxLines: 3,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return "Enter your address";
                }
                return null;
              },
            ),
            SizedBox(height: 10),

            TextFormField(
              controller: pincodeCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Pincode",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.pin_drop),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return "Enter your pincode";
                } else if (!RegExp(r'^[0-9]{6}$').hasMatch(value)) {
                  return "Enter a valid 6-digit pincode";
                }
                return null;
              },
            ),
            SizedBox(height: 20),

            /// PAYMENT METHOD
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Payment Method",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            SizedBox(height: 10),

            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
              ),
              value: "Cash on Delivery",
              items: ["Cash on Delivery", "UPI", "Credit/Debit Card"]
                  .map((method) => DropdownMenuItem(
                value: method,
                child: Text(method),
              ))
                  .toList(),
              onChanged: (value) {},
            ),
            SizedBox(height: 20,),

          ],
        ),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child:
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Total: ₹${widget.totalAmount}",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child:
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  // Empty check
                  if (nameCtrl.text.trim().isEmpty ||
                      phoneCtrl.text.trim().isEmpty ||
                      addressCtrl.text.trim().isEmpty ||
                      pincodeCtrl.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Please fill all details")),
                    );
                    return;
                  }

                  // Phone validation
                  if (!RegExp(r'^[0-9]{10}$').hasMatch(phoneCtrl.text.trim())) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Enter a valid 10-digit phone number")),
                    );
                    return;
                  }

                  // Pincode validation
                  if (!RegExp(r'^[0-9]{6}$').hasMatch(pincodeCtrl.text.trim())) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Enter a valid 6-digit pincode")),
                    );
                    return;
                  }

                  // Success message
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Order Placed Successfully!")),
                  );

                  Navigator.pop(context);
                },
                child: Text("Place Order", style: TextStyle(fontSize: 18)),
              )

            ),

          ],
        ),
      ),
    );
  }
}
