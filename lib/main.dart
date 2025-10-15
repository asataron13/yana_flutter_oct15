import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final List<Map<String, dynamic>> gadgets = [
    {'name': 'Smartphone', 'price': 25000},
    {'name': 'Laptop', 'price': 45000},
    {'name': 'Smartwatch', 'price': 12000},
    {'name': 'Wireless Earbuds', 'price': 8000},
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gadgets List',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Gadgets List'),
          centerTitle: true,
        ),
        body: ListView.builder(
          itemCount: gadgets.length,
          itemBuilder: (context, index) {
            final gadget = gadgets[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: ListTile(
                leading: const Icon(Icons.devices),
                title: Text(gadget['name']),
                subtitle: Text('Price: ₱${gadget['price']}'),
                trailing: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content:
                            Text('You purchased ${gadget['name']}!'),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  child: const Text('Buy'),
                ),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'You viewed ${gadget['name']} – ₱${gadget['price']}.',
                      ),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
