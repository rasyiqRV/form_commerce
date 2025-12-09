import 'package:flutter/material.dart';
import 'form.dart'; // Pastikan file form.dart ada di lokasi yang benar

void main() {
  runApp(const MyApp());
}

// --- MODEL DATA ---
class Product {
  String id;
  String name;
  String description;
  double price;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
  });
}

// --- TEMA APLIKASI (Soft UI) ---
class AppTheme {
  static Color primaryColor = const Color(0xFF6C63FF);
  static Color secondaryColor = const Color(0xFFEEF2FF);
  static Color backgroundColor = const Color(0xFFF8F9FD);

  static InputDecoration inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Colors.grey.shade200),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: primaryColor),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Soft CRUD',
      theme: ThemeData(
        scaffoldBackgroundColor: AppTheme.backgroundColor,
        primaryColor: AppTheme.primaryColor,
        useMaterial3: true,
        fontFamily: 'Poppins',
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.black87),
          titleTextStyle: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      home: const ProductListScreen(),
    );
  }
}

// --- HALAMAN UTAMA (LIST) ---
class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  // Dummy Data
  List<Product> products = [
    Product(
      id: '1',
      name: 'Nike Air Jordan',
      description: 'Sepatu sneakers klasik',
      price: 2500000,
    ),
    Product(
      id: '2',
      name: 'Apple Watch SE',
      description: 'Smartwatch minimalis',
      price: 4200000,
    ),
  ];

  // Navigasi ke Form (Imported from form.dart)
  void _navigateToForm({Product? product, int? index}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductFormScreen(product: product),
      ),
    );

    if (result != null && result is Product) {
      setState(() {
        if (index != null) {
          products[index] = result; // Update
        } else {
          products.add(result); // Create
        }
      });
    }
  }

  void _deleteProduct(int index) {
    setState(() {
      products.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Item dihapus"),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Shopping Cart")),
      body: products.isEmpty
          ? Center(
              child: Text(
                "Belum ada item",
                style: TextStyle(color: Colors.grey.shade400),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final item = products[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.05),
                        spreadRadius: 2,
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: AppTheme.secondaryColor,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Icon(
                        Icons.shopping_bag_outlined,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    title: Text(
                      item.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(
                      "Rp ${item.price.toStringAsFixed(0)}",
                      style: TextStyle(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    // --- BAGIAN YANG DIREVISI ---
                    // Menggunakan Row untuk menampilkan dua ikon (Edit & Delete) berdampingan
                    trailing: Row(
                      mainAxisSize:
                          MainAxisSize.min, // Agar Row hanya selebar kontennya
                      children: [
                        // Ikon Edit (Pensil Oranye)
                        IconButton(
                          icon: const Icon(
                            Icons.edit_rounded,
                            color: Colors.orangeAccent,
                          ),
                          onPressed: () =>
                              _navigateToForm(product: item, index: index),
                        ),
                        // Ikon Delete (Sampah Merah)
                        IconButton(
                          icon: Icon(
                            Icons.delete_outline_rounded,
                            color: Colors.red.shade300,
                          ),
                          onPressed: () => _deleteProduct(index),
                        ),
                      ],
                    ),
                    // --- AKHIR BAGIAN YANG DIREVISI ---
                    onTap: () => _navigateToForm(product: item, index: index),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _navigateToForm(),
        backgroundColor: AppTheme.primaryColor,
        elevation: 4,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text(
          "Tambah Item",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
