import 'package:ecom_api/provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BuyNowPage extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;
  final double totalAmount;

  BuyNowPage({required this.cartItems, required this.totalAmount});

  @override
  _BuyNowPageState createState() => _BuyNowPageState();
}

class _BuyNowPageState extends State<BuyNowPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController();
  final TextEditingController addressCtrl = TextEditingController();
  final TextEditingController pincodeCtrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var cartObject = Provider.of<CartProduct>(context);

    double total = widget.totalAmount > 0 ? widget.totalAmount : 0;
    if (cartObject.cartList.isNotEmpty) {
      total = cartObject.cartList.fold(0, (sum, item) {
        double price = double.tryParse(item['price'].toString()) ?? 0;
        int qty = item['quantity'] ?? 1;
        return sum + (price * qty);
      });
    }

    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(colors: [ Colors.black87, Colors.white30
              ],)
          ),
        ),
        title: Center(child: Text("Buy Now")),
      ),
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
                String imageUrl = '';

                if (item['images'] is List && item['images'].isNotEmpty) {
                  imageUrl = item['images'][0].toString();
                } else if (item['images'] is String &&
                    item['images'].toString().isNotEmpty) {
                  imageUrl = item['images'].toString();
                }

                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 3,
                  child: ListTile(
                    leading: imageUrl.isNotEmpty
                        ? ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        height: 100,
                        width: 60,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(10)
                        ),
                        child: Image.network(imageUrl,
                            width: 60, height: 60, fit: BoxFit.fill),
                      ),
                    )
                        : Icon(Icons.image, size: 50),
                    title: Text(item['title'] ?? "No Title",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle:
                    Text("₹${item['price']} x ${item['quantity']}"),
                    trailing: Text(
                      "₹${(double.tryParse(item['price'].toString()) ?? 0) * (item['quantity'] ?? 1)}",
                      style:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                );
              },
            ),

            SizedBox(height: 20),

            /// TOTAL AMOUNT
            Text(
              "Total: ₹$total",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            /// SHIPPING ADDRESS
            Text("Shipping Address",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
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
            Text("Payment Method",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                border:
                OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
              value: "Cash on Delivery",
              items: [
                "Cash on Delivery",
                "UPI",
                "Credit/Debit Card",
              ]
                  .map((method) => DropdownMenuItem(
                value: method,
                child: Text(method),
              ))
                  .toList(),
              onChanged: (value) {},
            ),

            SizedBox(height: 30),

            /// CONFIRM BUTTON

          ],
        ),
      ),
      bottomNavigationBar:  Padding(
        padding: const EdgeInsets.all(8.0),
        child: SizedBox(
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
      ),
    );
  }
}
