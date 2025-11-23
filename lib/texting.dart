import 'package:flutter/material.dart';

final contone = TextEditingController();
final conttwo = TextEditingController();
final formkey = GlobalKey<FormState>();

class Texting extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: formkey,

        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: TextFormField(
                controller: contone,
                decoration: InputDecoration(
                  labelText: 'First Name',
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.search),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: TextFormField(
                controller: conttwo,
                decoration: InputDecoration(
                  labelText: 'Last Name',
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.search),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                print(contone.text);
                contone.clear();
                print(conttwo.text);
                conttwo.clear();
              },
              child: Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
