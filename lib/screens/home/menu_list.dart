import 'package:flutter/material.dart';
import '../../localization/app_localizations.dart';

class MenuList extends StatelessWidget {
  final String category; // "foods", "drinks", "desserts"

  const MenuList({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final localize = AppLocalizations.of(context);

    // Misol uchun menu elementlari
    final List<Map<String, dynamic>> menuItems = [
      {"name": "Osh", "price": 25000, "icon": Icons.rice_bowl},
      {"name": "Shashlik", "price": 18000, "icon": Icons.lunch_dining},
      {"name": "Choy", "price": 5000, "icon": Icons.local_cafe},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(localize.translate(category)), // JSON dan nom
      ),
      body: ListView.builder(
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          final item = menuItems[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Icon(item["icon"], color: Colors.deepOrange, size: 36),
              title: Text(item["name"]),
              subtitle: Text("${item["price"]} so'm"),
              trailing: ElevatedButton(
                onPressed: () {},
                child: Text(localize.translate("add_to_cart")),
              ),
            ),
          );
        },
      ),
    );
  }
}
