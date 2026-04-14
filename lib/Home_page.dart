import 'package:flutter/material.dart';
import 'Second_page.dart';

class HomePage extends StatelessWidget {
  // inisiali sasi data produk
  final String name;
  final String imageUrl;
  final int price;
  final String description;

  // constructor untuk menerima data produk
  HomePage({
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Halaman Home"),
        backgroundColor: Color.fromARGB(255, 11, 255, 19),
      ),
      body: Column(
        children: [
          Image.network(imageUrl, width: 200, height: 300, fit: BoxFit.cover),
          Text(
            name,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Text(
            price.toString(),
            style: TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          ElevatedButton(
            child: Text("Lihat Detail"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SecondPage(
                    name: name,
                    imageUrl: imageUrl,
                    price: price,
                    description: description,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
