import 'package:flutter/material.dart';
import '../../../../app/layout/responsive_scaffold.dart';
import '../widgets/menu_grid.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // di MenuScreen.build
return ResponsiveScaffold(
  currentIndex: 0,
  child: const MenuGrid(),
);


  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({required this.title, required this.price});
  final String title;
  final int price;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title),
        subtitle: Text('Rp $price'),
        trailing: IconButton(
          icon: const Icon(Icons.add_shopping_cart_outlined),
          onPressed: () {}, // akan dihubungkan di Bagian 3 (Riverpod)
        ),
      ),
    );
  }
}
