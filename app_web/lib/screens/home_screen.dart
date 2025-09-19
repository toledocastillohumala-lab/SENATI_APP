import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/producto_item.dart';
import '../services/api_service.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> products = [];
  List<Product> cart = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final prods = await ApiService.fetchProducts();
      final c = await ApiService.fetchCart();
      setState(() {
        products = prods;
        cart = c;
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error cargando datos: $e')),
      );
    }
  }

  void addToCart(Product product, int quantity) async {
    try {
      await ApiService.addToCart(product.id!, quantity);
      final updatedCart = await ApiService.fetchCart();
      setState(() {
        cart = updatedCart;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al agregar al carrito: $e')),
      );
    }
  }

  double get total {
    return cart.fold(0.0, (sum, item) => sum + (item.price * item.quantity));
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Carreras SENATI'),
        backgroundColor: const Color(0xFF164C9A),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () => _showCartDialog(context),
              ),
              if (cart.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.red,
                    child: Text(
                      '${cart.fold<int>(0, (sum, item) => sum + item.quantity)}',
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFF164C9A)),
              child: const Align(
                alignment: Alignment.bottomLeft,
                child: Text('Menú', style: TextStyle(color: Colors.white, fontSize: 24)),
              ),
            ),
            ListTile(title: const Text('Sinfo'), onTap: () {}),
            ListTile(title: const Text('Mis Cursos'), onTap: () {}),
            ListTile(title: const Text('Horario'), onTap: () {}),
            ListTile(title: const Text('Mi Cuenta'), onTap: () {}),
            ListTile(title: const Text('Cumpleaños'), onTap: () {}),
            ListTile(title: const Text('Enlaces'), onTap: () {}),
            ListTile(title: const Text('Cronograma'), onTap: () {}),
            ListTile(title: const Text('Mi Identificación'), onTap: () {}),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: products.length,
        padding: const EdgeInsets.all(16),
        itemBuilder: (ctx, i) {
          final product = products[i];
          final quantity = cart.firstWhere(
            (item) => item.id == product.id,
            orElse: () => Product(id: 0, name: '', price: 0),
          ).quantity;

          return ProductItem(
            name: product.name,
            price: product.price,
            quantity: quantity,
            onAdd: () => addToCart(product, 1),
            onRemove: () => addToCart(product, -1),
          );
        },
      ),
    );
  }

  void _showCartDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Carrito de Compras', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const Divider(),
              ...cart.map((item) => ListTile(
                    title: Text('${item.name} (x${item.quantity})'),
                    subtitle: Text('S/ ${(item.price * item.quantity).toStringAsFixed(2)}'),
                  )),
              const Divider(),
              Text('Total: S/ ${total.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () async {
                  Navigator.pop(context);
                  try {
                    await ApiService.checkout();
                    setState(() => cart.clear());
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Compra realizada')));
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error en pago: $e')));
                  }
                },
                child: const Text('Pagar'),
              )
            ],
          ),
        );
      },
    );
  }
}
