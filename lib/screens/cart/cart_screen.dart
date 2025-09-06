import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> cartItems = [
      {"name": "Osh", "price": 25000, "quantity": 1},
      {"name": "Choy", "price": 5000, "quantity": 2},
    ];

    int total = cartItems.fold(0, (sum, item) => (item["price"] * item["quantity"]) + sum);

    return Scaffold(
      appBar: AppBar(title: const Text("Savatcha")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(item["name"]),
                    subtitle: Text("${item["price"]} so'm x ${item["quantity"]}"),
                    trailing: Text("${item["price"] * item["quantity"]} so'm"),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text("Umumiy summa: $total so'm", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text("To'lov qilish"),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
