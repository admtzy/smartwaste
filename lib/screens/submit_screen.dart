import 'package:flutter/material.dart';
import '../services/product_service.dart';

class SubmitScreen extends StatefulWidget {
  const SubmitScreen({super.key});

  @override
  State<SubmitScreen> createState() => _SubmitScreenState();
}

class _SubmitScreenState extends State<SubmitScreen> {
  final TextEditingController name = TextEditingController();
  final TextEditingController price = TextEditingController();
  final TextEditingController description = TextEditingController();
  final TextEditingController github = TextEditingController();

  bool isLoading = false;

  Future<void> submitTugas() async {
    // Validasi
    if (name.text.isEmpty ||
        price.text.isEmpty ||
        description.text.isEmpty ||
        github.text.isEmpty) {
      _showSnackBar("Semua field wajib diisi", Colors.orange);
      return;
    }

    final doublePrice = double.tryParse(price.text);
    if (doublePrice == null) {
      _showSnackBar("Harga harus berupa angka", Colors.redAccent);
      return;
    }

    setState(() => isLoading = true);

    // API Call
    final success = await ProductService.submitTugas(
      name: name.text,
      price: doublePrice,
      description: description.text,
      githubUrl: github.text,
    );

    setState(() => isLoading = false);

    if (success) {
      if (mounted) {
        _showSnackBar("Tugas berhasil dikirim!", Colors.green);
        Navigator.pop(context);
      }
    } else {
      if (mounted) {
        _showSnackBar("Gagal submit tugas", Colors.redAccent);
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
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("Submit Tugas"),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // Background Hijau di Atas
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
                const SizedBox(height: 10),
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
                        _buildSectionTitle("Detail Tugas & Produk"),
                        const SizedBox(height: 20),
                        
                        _buildTextField(
                          controller: name,
                          label: "Nama Produk",
                          icon: Icons.inventory_2_outlined,
                          hint: "Masukkan nama produk",
                        ),
                        const SizedBox(height: 16),
                        
                        _buildTextField(
                          controller: price,
                          label: "Harga",
                          icon: Icons.payments_outlined,
                          hint: "0",
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 16),
                        
                        _buildTextField(
                          controller: github,
                          label: "Github URL",
                          icon: Icons.code_rounded,
                          hint: "https://github.com/username/repo",
                        ),
                        const SizedBox(height: 16),
                        
                        _buildTextField(
                          controller: description,
                          label: "Deskripsi",
                          icon: Icons.notes_rounded,
                          hint: "Tulis deskripsi tugas di sini...",
                          maxLines: 3,
                        ),
                        
                        const SizedBox(height: 30),
                        
                        // Tombol Submit
                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: ElevatedButton(
                            onPressed: isLoading ? null : submitTugas,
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
                                    "SUBMIT SEKARANG",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.1,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.info_outline, size: 16, color: Colors.grey),
                    SizedBox(width: 8),
                    Text(
                      "Data akan langsung terkirim ke sistem",
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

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

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextField(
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
    );
  }
}