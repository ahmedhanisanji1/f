import 'package:f/itemdetails.dart';
import 'package:f/product.dart';
import 'package:flutter/material.dart';

class Itemlist extends StatelessWidget {
  const Itemlist({super.key, required this.item});

  final Product item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ItemDetail(item: item)),
        );
      },
      child: Card(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 30),
              child: Icon(item.icon, color: Colors.indigo, size: 65),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                item.text1,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Text(item.text2, style: TextStyle(color: Colors.grey)),
            ),
          ],
        ),
      ),
    );
  }
}
