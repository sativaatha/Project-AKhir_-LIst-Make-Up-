import 'package:flutter/material.dart';
import '../controllers/MakeUp_controller.dart';
import '../models/MakeUp_model.dart';
import '../widget/ModelWidget.dart'; // Impor widget kustom Anda

class MakeUp_view extends StatefulWidget {
  const MakeUp_view({super.key});

  @override
  State<MakeUp_view> createState() => _MakeUp_viewState();
}

class _MakeUp_viewState extends State<MakeUp_view> {
  final fromKey = GlobalKey<FormState>();
  MakeupController makeupController = MakeupController();

  TextEditingController name = TextEditingController();
  TextEditingController description = TextEditingController();
  TextEditingController imagePath = TextEditingController();
  TextEditingController price = TextEditingController();
  TextEditingController category = TextEditingController();

  List<MakeupProductModel>? products;
  int? product_id;
  List buttonChoice = ["Update", "Hapus"];

  @override
  void initState() {
    super.initState();
    getProducts();
  }

  getProducts() {
    setState(() {
      products = makeupController.products;
    });
  }

  void _clearFormControllers() {
    name.text = '';
    description.text = '';
    imagePath.text = '';
    price.text = '';
    category.text = '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "This Is Rona Product!",
          style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
              color: Color(0xFF333333)),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: EdgeInsets.only(bottom: 80, top: 10),
        itemCount: products?.length ?? 0,
        itemBuilder: (context, index) {
          final product = products![index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            elevation: 1,
            // PERBAIKAN WARNA: Kartu produk diberi warna pink
            color: Color(0xFFFAEBEA),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              contentPadding: EdgeInsets.all(12),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  // Memuat dari aset
                  product.imagePath,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 60,
                      height: 60,
                      color: Colors.grey[200],
                      child: Icon(Icons.broken_image, color: Colors.grey[400]),
                    );
                  },
                ),
              ),
              title: Text(
                product.name,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                product.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: PopupMenuButton(
                icon: Icon(Icons.more_vert),
                onSelected: (value) {
                  if (value == "Update") {
                    setState(() {
                      product_id = product.id;
                    });
                    name.text = product.name;
                    description.text = product.description;
                    imagePath.text = product.imagePath;
                    price.text = product.price.toString();
                    category.text = product.category;

                    ModelWidget().showFullModal(context, addItemForm(index));
                  } else if (value == "Hapus") {
                    setState(() {
                      products!.removeWhere((item) => item.id == product.id);
                    });
                  }
                },
                itemBuilder: (BuildContext context) {
                  return buttonChoice.map((choice) {
                    return PopupMenuItem(
                      child: Text(choice),
                      value: choice,
                    );
                  }).toList();
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            product_id = null;
          });
          _clearFormControllers();
          ModelWidget().showFullModal(context, addItemForm(null));
        },
        child: Icon(Icons.add, color: Colors.white, size: 30),
        backgroundColor: Theme.of(context).colorScheme.secondary, // Blush Pink
        shape: CircleBorder(),
      ),
    );
  }

  // Form untuk Tambah/Update
  Widget addItemForm(int? index) {
    return Container(
      child: Form(
        key: fromKey,
        child: Column(
          children: [
            TextFormField(
              controller: name,
              decoration: InputDecoration(label: Text("Nama Produk")),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Nama Produk wajib diisi";
                }
                return null;
              },
            ),
            SizedBox(height: 10),
            TextFormField(
              controller: description,
              decoration: InputDecoration(label: Text("Deskripsi")),
              maxLines: 3,
            ),
            SizedBox(height: 10),
            TextFormField(
              controller: imagePath,
              decoration: InputDecoration(
                  label: Text("Path Aset (cth: assets/cushion.png)")),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Path Aset wajib diisi";
                }
                return null;
              },
            ),
            SizedBox(height: 10),
            TextFormField(
              controller: price,
              decoration: InputDecoration(label: Text("Harga")),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Harga harus diisi";
                }
                if (double.tryParse(value) == null) {
                  return "Harga harus angka";
                }
                return null;
              },
            ),
            SizedBox(height: 10),
            TextFormField(
              controller: category,
              decoration: InputDecoration(label: Text("Kategori")),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Kategori wajib diisi";
                }
                return null;
              },
            ),
            SizedBox(height: 25),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              ),
              onPressed: () {
                if (fromKey.currentState!.validate()) {
                  if (index != null) {
                    // Logika UPDATE
                    setState(() {
                      products![index].id = product_id!;
                      products![index].name = name.text;
                      products![index].description = description.text;
                      products![index].imagePath = imagePath.text;
                      products![index].price = double.parse(price.text);
                      products![index].category = category.text;
                    });
                    Navigator.pop(context);
                    _clearFormControllers();
                  } else {
                    // Logika ADD
                    int maxId = products!.isEmpty
                        ? 0
                        : products!
                            .map((p) => p.id)
                            .reduce((a, b) => a > b ? a : b);
                    int newId = maxId + 1;

                    setState(() {
                      products!.add(MakeupProductModel(
                        id: newId,
                        name: name.text,
                        description: description.text,
                        imagePath: imagePath.text,
                        price: double.parse(price.text),
                        category: category.text,
                      ));
                    });
                    Navigator.pop(context);
                    _clearFormControllers();
                  }
                }
              },
              child: Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}