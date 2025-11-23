import 'package:f/itemlist.dart';
import 'package:f/product.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<Product> Productts = [
    Product(icon: Icons.watch, text1: "SmartWatch", text2: "\$120.00"),
    Product(icon: Icons.headphones, text1: "Headphones", text2: "\$80.00"),
    Product(icon: Icons.laptop, text1: "Laptop", text2: "\$950.00"),
    Product(icon: Icons.camera_alt, text1: "Camera", text2: "\$400.00"),
    Product(icon: Icons.smartphone, text1: "Smartphone", text2: "\$500.00"),
    Product(icon: Icons.tablet, text1: "Tablet", text2: "\$400.00"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Center(
          child: Text("Home Page", style: TextStyle(color: Colors.white)),
        ),
      ),

      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 6,
          mainAxisSpacing: 6,
        ),
        itemCount: Productts.length,
        itemBuilder: (context, index) => Itemlist(item: Productts[index]),
      ),
    );
  }
}
