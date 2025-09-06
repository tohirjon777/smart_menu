import 'package:flutter/material.dart';
import '../../widgets/menu_card.dart';
import '../cart/cart_screen.dart';
import 'menu_list.dart';
import '../../localization/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localize = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(localize.translate("app_name")),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartScreen()),
              );
            },
            tooltip: localize.translate("cart"),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              localize.translate("categories"),
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                MenuCard(
                  title: localize.translate("foods"),
                  icon: Icons.restaurant,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                      const MenuList(category: "foods"), // key bilan
                    ),
                  ),
                ),
                MenuCard(
                  title: localize.translate("drinks"),
                  icon: Icons.local_drink,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                      const MenuList(category: "drinks"),
                    ),
                  ),
                ),
                MenuCard(
                  title: localize.translate("desserts"),
                  icon: Icons.icecream,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                      const MenuList(category: "desserts"),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
