import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Laptop Specification Catalog',
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Laptop Specification Catalog',
            style: TextStyle(
              fontSize: 20,
              letterSpacing: 8,
            ),
          ),
          backgroundColor: Colors.blueAccent,
        ),
        body: ListView(
          children: [
            LaptopListItem(
              name: 'Dell Inspiron 15',
              imageUrl: 'assets/images/Dell.jpg',
              price: 55000.0,
              ram: '8GB',
              storage: '512GB SSD',
              processor: 'Intel i5',
            ),
            LaptopListItem(
              name: 'HP Pavilion x360',
              imageUrl: 'assets/images/HP.jpg',
              price: 62000.0,
              ram: '16GB',
              storage: '1TB SSD',
              processor: 'Intel i7',
            ),
            LaptopListItem(
              name: 'Apple MacBook Air',
              imageUrl: 'assets/images/Apple.jpg',
              price: 95000.0,
              ram: '8GB',
              storage: '256GB SSD',
              processor: 'Apple M1',
            ),
            LaptopListItem(
              name: 'Lenovo ThinkPad E14',
              imageUrl: 'assets/images/Lenovo.jpg',
              price: 58000.0,
              ram: '8GB',
              storage: '512GB SSD',
              processor: 'Intel i5',
            ),
            LaptopListItem(
              name: 'Asus VivoBook S15',
              imageUrl: 'assets/images/Asus.jpg',
              price: 60000.0,
              ram: '16GB',
              storage: '512GB SSD',
              processor: 'Intel i7',
            ),
          ],
        ),
      ),
    );
  }
}

class LaptopListItem extends StatelessWidget {
  final String name, imageUrl, ram, storage, processor;
  final double price;

  LaptopListItem({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.ram,
    required this.storage,
    required this.processor,
  });

  final inrFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 2,
  );

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey, width: 0.5),
      ),
      elevation: 2,
      color: Colors.white,
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            color: Colors.grey[200],
            width: 200,
            height: 200,
            child: Image.asset(
              imageUrl,
              width: 160,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 10),
                Text(
                  inrFormat.format(price),
                  style: TextStyle(fontSize: 18, color: Colors.green[700]),
                ),
                SizedBox(height: 10),
                Text('Processor: $processor'),
                Text('RAM: $ram'),
                Text('Storage: $storage'),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                  ),
                  child: Text("Buy Now"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
