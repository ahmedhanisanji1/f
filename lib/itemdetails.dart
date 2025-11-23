import 'package:f/home.dart';
import 'package:f/product.dart';
import 'package:f/texting.dart';
import 'package:flutter/material.dart';

class ItemDetail extends StatelessWidget {
  const ItemDetail({super.key, required this.item});
  final Product item;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.indigo,
        title: Text("${item.text1} Details"),
      ),

      body: Center(
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Texting()),
            );
          },
          child: Card(
            child: ListTile(
              leading: Icon(item.icon),
              title: Text(item.text1),
              subtitle: Text(item.text2),
              trailing: Icon(Icons.star),
            ),
          ),
        ),
      ),
    );
  }
}
