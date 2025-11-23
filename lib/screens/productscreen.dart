import 'package:flutter/material.dart';
import 'package:match7/models/cart.dart';
import 'package:match7/models/product.dart';
import 'package:match7/screens/cartscreen.dart';
import 'package:provider/provider.dart';

class Productscreen extends StatelessWidget {
  const Productscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> products = [
      Product('buku'),
      Product('Tali'),
      Product('laptop'),
      Product('lampu'),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text('Daftar Product'),
        actions: [
          Padding(
            padding: EdgeInsetsGeometry.only(right: 20),
            child: Consumer<Cart>(
              builder: (context, cart, child) {
                return Badge(
                  label: Text('${cart.totalItem}'),
                  isLabelVisible: cart.totalItem > 0,
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cartscreen(),
                        ),
                      );
                    },
                    icon: Icon(Icons.shopping_cart),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            title: Text(product.nama),
            trailing: IconButton(
              onPressed: () {
                Provider.of<Cart>(context, listen: false).add(product);
              },
              icon: Icon(Icons.add_shopping_cart),
            ),
          );
        },
      ),
    );
  }
}
