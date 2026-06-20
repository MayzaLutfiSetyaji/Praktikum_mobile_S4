// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'result_page.dart';

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();

  String? _selectedCategory;
  String _selectedGender = 'Laki-laki';

  final List<String> _categories = [
    'Anak-anak',
    'Remaja',
    'Dewasa',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Kalkulator BMI",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          // Background gradient sebagai pengganti foto (lebih ringan)
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue.shade50,
              Colors.blue.shade100,
              Colors.blue.shade200,
            ],
          ),
          image: DecorationImage(
            image: AssetImage('assets/images/background_1.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  // Header Card dengan Icon
                  Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: LinearGradient(
                          colors: [Colors.blue.shade700, Colors.blue.shade900],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.fitness_center,
                            size: 50,
                            color: Colors.white,
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Hitung BMI Anda",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Body Mass Index Calculator",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  SizedBox(height: 20),
                  
                  // Form Card
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        children: [
                          // TextFormField untuk nama
                          _buildTextField(
                            controller: _nameController,
                            label: 'Nama Lengkap',
                            hint: 'Masukkan nama...',
                            icon: Icons.person,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Mohon isi nama lengkap';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 20),
                          
                          // TextFormField untuk berat badan
                          _buildTextField(
                            controller: _weightController,
                            label: 'Berat Badan',
                            hint: 'Contoh: 65',
                            suffix: 'kg',
                            icon: Icons.monitor_weight,
                            keyboardType: TextInputType.number,
                            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Mohon isi berat badan';
                              }
                              final weight = double.tryParse(value);
                              if (weight == null) return 'Masukkan angka yang valid';
                              if (weight <= 0) return 'Berat badan harus lebih dari 0';
                              if (weight > 300) return 'Berat badan maksimal 300 kg';
                              return null;
                            },
                          ),
                          SizedBox(height: 20),
                          
                          // TextFormField untuk tinggi badan
                          _buildTextField(
                            controller: _heightController,
                            label: 'Tinggi Badan',
                            hint: 'Contoh: 170',
                            suffix: 'cm',
                            icon: Icons.height,
                            keyboardType: TextInputType.number,
                            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Mohon isi tinggi badan';
                              }
                              final height = double.tryParse(value);
                              if (height == null) return 'Masukkan angka yang valid';
                              if (height <= 0) return 'Tinggi badan harus lebih dari 0';
                              if (height > 250) return 'Tinggi badan maksimal 250 cm';
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  SizedBox(height: 20),
                  
                  // Kategori dan Gender Card
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        children: [
                          // Dropdown untuk kategori usia
                          _buildDropdown(),
                          SizedBox(height: 20),
                          
                          // Radio button jenis kelamin
                          _buildGenderRadio(),
                        ],
                      ),
                    ),
                  ),
                  
                  SizedBox(height: 30),
                  
                  // Tombol Hitung dengan animasi
                  _buildSubmitButton(),
                  
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Widget untuk TextField yang konsisten
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    String? suffix,
    IconData? icon,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(fontWeight: FontWeight.w500),
        hintText: hint,
        prefixIcon: icon != null ? Icon(icon, color: Colors.blue.shade700) : null,
        suffixText: suffix,
        suffixStyle: TextStyle(color: Colors.blue.shade700, fontWeight: FontWeight.bold),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.blue.shade700, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      ),
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      textCapitalization: TextCapitalization.words,
    );
  }

  // Widget Dropdown
  Widget _buildDropdown() {
    return DropdownButtonFormField<String>(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Mohon pilih kategori usia';
        }
        return null;
      },
      value: _selectedCategory,
      decoration: InputDecoration(
        labelText: 'Kategori Usia',
        labelStyle: TextStyle(fontWeight: FontWeight.w500),
        prefixIcon: Icon(Icons.cake, color: Colors.blue.shade700),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.blue.shade700, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
      hint: Text('Pilih kategori...'),
      items: _categories.map((category) {
        return DropdownMenuItem(
          value: category,
          child: Text(category),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          _selectedCategory = value;
        });
      },
    );
  }

  // Widget Gender Radio
  Widget _buildGenderRadio() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Jenis Kelamin',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 16,
            color: Colors.grey.shade800,
          ),
        ),
        SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Card(
                elevation: _selectedGender == 'Laki-laki' ? 2 : 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: _selectedGender == 'Laki-laki' 
                        ? Colors.blue.shade700 
                        : Colors.grey.shade300,
                    width: _selectedGender == 'Laki-laki' ? 2 : 1,
                  ),
                ),
                child: InkWell(
                  onTap: () {
                    setState(() {
                      _selectedGender = 'Laki-laki';
                    });
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.male,
                          color: _selectedGender == 'Laki-laki' 
                              ? Colors.blue.shade700 
                              : Colors.grey,
                          size: 28,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Laki-laki',
                          style: TextStyle(
                            fontWeight: _selectedGender == 'Laki-laki' 
                                ? FontWeight.bold 
                                : FontWeight.normal,
                            color: _selectedGender == 'Laki-laki' 
                                ? Colors.blue.shade700 
                                : Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Card(
                elevation: _selectedGender == 'Perempuan' ? 2 : 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: _selectedGender == 'Perempuan' 
                        ? Colors.pink.shade400 
                        : Colors.grey.shade300,
                    width: _selectedGender == 'Perempuan' ? 2 : 1,
                  ),
                ),
                child: InkWell(
                  onTap: () {
                    setState(() {
                      _selectedGender = 'Perempuan';
                    });
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.female,
                          color: _selectedGender == 'Perempuan' 
                              ? Colors.pink.shade400 
                              : Colors.grey,
                          size: 28,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Perempuan',
                          style: TextStyle(
                            fontWeight: _selectedGender == 'Perempuan' 
                                ? FontWeight.bold 
                                : FontWeight.normal,
                            color: _selectedGender == 'Perempuan' 
                                ? Colors.pink.shade400 
                                : Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Widget Submit Button dengan efek hover/animasi
  Widget _buildSubmitButton() {
    return ElevatedButton(
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          if (_selectedCategory == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Silakan pilih kategori usia terlebih dahulu'),
                backgroundColor: Colors.orange,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
            return;
          }
          
          try {
            final nama = _nameController.text.trim();
            final berat = double.parse(_weightController.text);
            final tinggi = double.parse(_heightController.text) / 100;
            final bmi = berat / (tinggi * tinggi);
            
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ResultPage(
                  nama: nama,
                  bmi: bmi,
                  gender: _selectedGender,
                  kategori: _selectedCategory!,
                ),
              ),
            );
          } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Terjadi kesalahan: $e'),
                backgroundColor: Colors.red,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        minimumSize: Size(double.infinity, 55),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        elevation: 5,
        shadowColor: Colors.blue.shade300,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.calculate, size: 24),
          SizedBox(width: 12),
          Text(
            "Hitung BMI",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }
}