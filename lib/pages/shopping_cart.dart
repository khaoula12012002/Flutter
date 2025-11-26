import 'package:flutter/material.dart';

class ShoppingCart extends StatefulWidget {
  const ShoppingCart({super.key});

  @override
  State<ShoppingCart> createState() => _ShoppingCartState();
}

class _ShoppingCartState extends State<ShoppingCart> {
  // Liste des jeux dans le panier
  final List<Map<String, dynamic>> _cartItems = [
    {
      'image': 'assets/images/dmc5.jpg',
      'title': 'Devil May Cry 5',
      'price': 200,
    },
    {
      'image': 'assets/images/re8.jpg',
      'title': 'Resident Evil Village',
      'price': 200,
    },
    {
      'image': 'assets/images/nfs.jpg',
      'title': 'Need for Speed Heat',
      'price': 100,
    },
  ];

  int _calculateTotal() {
    int total = 0;
    for (var item in _cartItems) {
      total += item['price'] as int;
    }
    return total;
  }

  void _removeItem(int index) {
    setState(() {
      _cartItems.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Panier"),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          // Total en haut
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: Colors.white,
            child: Text(
              "Total : ${_calculateTotal()} TND",
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Divider(height: 1, thickness: 1),

          // Liste des articles
          Expanded(
            child: _cartItems.isEmpty
                ? const Center(
              child: Text(
                "Votre panier est vide",
                style: TextStyle(fontSize: 18),
              ),
            )
                : ListView.builder(
              itemCount: _cartItems.length,
              itemBuilder: (context, index) {
                final item = _cartItems[index];
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 3,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      // Icône de suppression
                      GestureDetector(
                        onTap: () {
                          _removeItem(index);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          child: const Icon(
                            Icons.delete,
                            size: 30,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),

                      // Image du jeu
                      ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: Image.asset(
                          item['image'],
                          width: 120,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                      ),

                      const Spacer(),

                      // Prix
                      Text(
                        "${item['price']} TND",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}