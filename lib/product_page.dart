import 'package:flutter/material.dart';
import 'package:mrlar505/app_drawer.dart';

final List<Map<String, dynamic>> products = [
  {'name': 'POCO F5', 'price': '7,999,000', 'icon': Icons.phone_android},
  {'name': 'NITRO V15', 'price': '1,4599,000', 'icon': Icons.laptop},
  {'name': 'ເຂົາຜັດ', 'price': '25,000', 'icon': Icons.food_bank},
  {'name': 'ກາແລັມ', 'price': '15,000', 'icon': Icons.icecream},
];

class ProductPage extends StatelessWidget {
  final String title;
  const ProductPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      drawer: const AppDrawer(),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: Icon(product['icon'], color: Colors.blue),
              title: Text(product['name']),
              subtitle: Text('ລາຄາ: ${product['price']} ກີບ'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('ເລືອກສິນຄ້າ: ${product['name']}')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}