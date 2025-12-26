import 'package:flutter/material.dart';
import 'package:fruite_app/info_fruite.dart';

void main() {
  runApp(FruitesApp());
}

class FruitesApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Fruites'), backgroundColor: Colors.amber),
        body: SingleChildScrollView(
          child: Column(
            children: [
              for (int i = 0; i < listFruites.length; i += 2)
                Row(
                  children: [
                    fruitCard(i),
                    Spacer(),
                    if (i + 1 < listFruites.length) fruitCard(i + 1),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget fruitCard(int index) {
    return Card(
      margin: EdgeInsets.only(top: 10),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 247, 247, 247),
            ),
            child: Image.asset(
              listFruites[index].imageFruite,
              width: 150,
              height: 100,
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(height: 10),
          Container(
            width: 200,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: Colors.white),
            child: Text(
              listFruites[index].nameFruite,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
