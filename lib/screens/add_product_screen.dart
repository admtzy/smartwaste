import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final TextEditingController name = TextEditingController();
  final TextEditingController price = TextEditingController();
  final TextEditingController description = TextEditingController();
  bool isLoading = false;

  Future<void> saveProduct() async {
    // Validasi Input Kosong
    if (name.text.isEmpty || price.text.isEmpty || description.text.isEmpty) {
      _showSnackBar("Semua field wajib diisi", Colors.orange);
      return;
    }

    // Validasi Harga
    final doublePrice = double.tryParse(price.text);
    if (doublePrice == null) {
      _showSnackBar("Harga harus berupa angka", Colors.redAccent);
      return;
    }

    setState(() => isLoading = true);

    final product = ProductModel(
      name: name.text,
      price: doublePrice,
      description: description.text,
    );

    final success = await ProductService.addProduct(product);

    setState(() => isLoading = false);

    if (success) {
      if (mounted) {
        _showSnackBar("Produk berhasil disimpan!", Colors.green);
        Navigator.pop(context);
      }
    } else {
      if (mounted) {
        _showSnackBar("Gagal menyimpan produk", Colors.redAccent);
      }
    }
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50], // Background abu-abu muda yang bersih
      appBar: AppBar(
        title: const Text("Tambah Produk Baru"),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // Background dekoratif hijau di bagian atas
          Container(
            height: 100,
            decoration: BoxDecoration(
              color: Colors.green.shade700,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 20),
                // Card Utama Form
                Card(
                  elevation: 8,
                  shadowColor: Colors.black26,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSectionTitle("Informasi Barang"),
                        const SizedBox(height: 20),
                        _buildTextField(
                          controller: name,
                          label: "Nama Produk",
                          icon: Icons.shopping_bag_outlined,
                          hint: "Contoh: Limbah Tekstil Katun",
                        ),
                        const SizedBox(height: 20),
                        _buildTextField(
                          controller: price,
                          label: "Harga (Rp)",
                          icon: Icons.monetization_on_outlined,
                          hint: "0.00",
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 20),
                        _buildTextField(
                          controller: description,
                          label: "Deskripsi",
                          icon: Icons.description_outlined,
                          hint: "Jelaskan kondisi barang...",
                          maxLines: 4,
                        ),
                        const SizedBox(height: 30),
                        // Tombol Simpan
                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: ElevatedButton(
                            onPressed: isLoading ? null : saveProduct,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green.shade700,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              elevation: 2,
                            ),
                            child: isLoading
                                ? const CircularProgressIndicator(color: Colors.white)
                                : const Text(
                                    "SIMPAN PRODUK",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.2,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "Pastikan data yang Anda masukkan sudah benar sebelum disimpan.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget pembantu untuk judul section
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.green.shade900,
      ),
    );
  }

  // Widget pembantu untuk input field yang konsisten
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          decoration: InputDecoration(
            labelText: label,
            hintText: hint,
            prefixIcon: Icon(icon, color: Colors.green.shade700),
            filled: true,
            fillColor: Colors.green.withOpacity(0.05),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.green.shade700, width: 1.5),
            ),
            floatingLabelStyle: TextStyle(color: Colors.green.shade700),
          ),
        ),
      ],
    );
  }
}