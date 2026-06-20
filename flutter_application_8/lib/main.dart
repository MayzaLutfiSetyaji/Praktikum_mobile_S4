import 'package:flutter/material.dart';
import 'package:flutter_application_8/item_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi List Item',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ItemListPage(),
    );
  }
}

class ItemListPage extends StatefulWidget {
  const ItemListPage({super.key});

  @override
  State<ItemListPage> createState() => _ItemListPageState();
}

class _ItemListPageState extends State<ItemListPage> {
  List<ItemModel> _items = [];
  List<ItemModel> _filteredItems = [];

  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  //Data dummy awal
  final List<ItemModel> _dummyItems = [
    ItemModel(id: 1, name: "Puding Coklat", description: "Makanan Manis"),
    ItemModel(id: 2, name: "Bumbu Kacang", description: "Bumbu Makanan"),
    ItemModel(id: 3, name: "Pempek Kapal Karam", description: "Makanan Gurih"),
  ];

  @override
  void initState() {
    super.initState();
    _loaddata();
  }

  void _filterItems() {
    String query = _searchController.text.toLowerCase();

    setState(() {
      if (query.isEmpty) {
        _filteredItems = List.from(_items);
      } else {
        _filteredItems = _items.where((item) {
          return item.name.toLowerCase().contains(query.toLowerCase()) ||
          item.description.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }
  
  //Menyimpan data ke Shared Preferences
  Future<void> _saveData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<Map<String, dynamic>> itemsMap =
      _items.map((item) => item.toMap()).toList();
    String itemsString = json.encode(itemsMap);
    await prefs.setString('items_list', itemsString);
  }

  //Menambah item baru
  Future<void> _addItem() async {
    if (_nameController.text.isEmpty || _descController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Nama dan deskripsi tidak boleh kosong')),
      );
      return;
    }

    int newId = _items.isNotEmpty ? _items.last.id + 1 : 1 ;
    ItemModel newItem = ItemModel(
      id: newId,
      name: _nameController.text,
      description: _descController.text,
    );

    setState(() {
      _items.add(newItem);
      _filterItems();
    });

    await _saveData();
    _nameController.clear();
    _descController.clear();

    Navigator.pop(context); //Menutup dialog
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Item berhasil ditambahkan'))
    );
  }

  //Menghapus item berdasarkan Id
  Future<void> _deleteItem(int id) async{
    setState(() {
      _items.removeWhere((item) => item.id == id);
      _filterItems();
    });
    await _saveData();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Item berhasil dihapus'))
    );
  }

  //Menampilkan dialog untuk menambah item
  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Tambah item baru'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _nameController,
                decoration: InputDecoration(labelText: 'Nama Item'),
              ),
              TextField(
                controller: _descController,
                decoration: InputDecoration(labelText: 'Deskripsi'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context), 
              child: Text('Batal'),
            ),
            ElevatedButton(
              onPressed: _addItem, 
              child: Text('Simpan'),
            ),
          ],
        );
      }
    );
  }

  //Load data dari Shared Preferences
  Future<void> _loaddata() async {
    SharedPreferences prefs = await SharedPreferences.getInstance(); 
    String? itemsString = prefs.getString('items_list');

    if (itemsString != null) {
      List<dynamic> itemsMap = json.decode(itemsString); 
      setState(() {
        _items = itemsMap.map((item) => ItemModel.fromMap(item)).toList();
        _filteredItems = List.from(_items);
      });
    } else {
      //Jika belum ada, gunakan data dummy
      setState(() {
        _items = List.from(_dummyItems);
        _filteredItems = List.from(_items);
      });
      await _saveData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Item"),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(60.0),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Cari Item...',
                  prefixIcon: Icon(Icons.search, color: Colors.blue),
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.clear, color: Colors.grey),
                        onPressed: () {
                          _searchController.clear();
                          _filterItems();
                        },
                      ),
                    ],
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12 )
                ),
                onSubmitted: (_) {
                  _filterItems();
                },
                onChanged: (_) {
                  _filterItems();
                },
              ),
            ),
          ),
        ),
      ),
      body: _filteredItems.isEmpty
          ? Center(
              child: Text("Tidak ada item. Tambahkan item baru"),
          )
          : ListView.builder(
            itemCount: _filteredItems.length,
            itemBuilder: (context, index) {
              final item = _filteredItems[index];
              return Card(
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text("${item.id}"),
                    backgroundColor: Colors.blue,
                  ),
                  title: Text(
                    item.name,
                    style: TextStyle(fontWeight: FontWeight.bold)
                  ),
                  subtitle: Text(item.description),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      _deleteItem(item.id);
                    },
                  ),
                )
              );
            }
          ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: Icon(Icons.add),
        tooltip: "Tambah Item",
      ),
    );
  }
}
