import 'package:flutter/material.dart';
import 'package:last_project/modal/modal_widget.dart';
import 'package:last_project/models/prod_model.dart';
import 'package:last_project/widgets/navbar.dart';
import 'package:last_project/controller/prod_controller.dart';

class CrudPage extends StatefulWidget {
  const CrudPage({super.key});

  @override
  State<CrudPage> createState() => _CrudPageState();
}

class _CrudPageState extends State<CrudPage> {
  final formKey = GlobalKey<FormState>();
  CrudController crudController = CrudController();
  TextEditingController namaController = TextEditingController();
  TextEditingController hargaController = TextEditingController();
  TextEditingController stokController = TextEditingController();
  TextEditingController fotoController = TextEditingController();
  List buttonChoice = ["Update", "Delete"];
  List? prod;
  // ignore: non_constant_identifier_names
  int? prod_id;
  getProd() {
    setState(() {
      prod = crudController.prod;
    });
  }

  @override
  void initState() {
    super.initState();
    getProd();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const MyNavbar(currentIndex: 0),
      appBar: AppBar(
        title: Text("CRUD Page"),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                prod_id = null;
              });
              namaController.text = '';
              fotoController.text = '';
              hargaController.text = '';
              stokController.text = '';
              ModalWidget().showFullModal(context, addItem(null));
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: prod!.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: Image(image: AssetImage(prod![index].foto)),
              title: Text(prod![index].nama),
              trailing: PopupMenuButton(
                itemBuilder: (BuildContext context) {
                  return buttonChoice.map((r) {
                    return PopupMenuItem(
                      value: r,
                      child: Text(r),
                      onTap: () {
                        if (r == "Update") {
                          setState(() {
                            prod_id = prod![index].id;
                          });

                          namaController.text = prod![index].nama;
                          fotoController.text = prod![index].foto;
                          hargaController.text = prod![index].harga.toString();
                          stokController.text = prod![index].stok.toString();
                          ModalWidget().showFullModal(context, addItem(index));
                        } else if (r == "Delete") {
                          prod!.removeWhere(
                            (item) => item.id == prod![index].id,
                          );
                          getProd();
                        }
                      },
                    );
                  }).toList();
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget addItem(int? index) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          TextFormField(
            controller: namaController,
            decoration: InputDecoration(label: Text("Nama Produk")),
            validator: (value) {
              if (value!.isEmpty) {
                return 'Nama produk tidak boleh kosong';
              } else {
                return null;
              }
            },
          ),
          TextFormField(
            controller: fotoController,
            decoration: InputDecoration(label: Text("Foto Produk")),
            validator: (value) {
              if (value!.isEmpty) {
                return 'Foto produk tidak boleh kosong';
              } else {
                return null;
              }
            },
          ),
          TextFormField(
            controller: hargaController,
            decoration: InputDecoration(label: Text("Harga Produk")),
            keyboardType: TextInputType.number,
            validator: (value) {
              if (value!.isEmpty) {
                return 'Harga produk tidak boleh kosong';
              } else {
                return null;
              }
            },
          ),
          TextFormField(
            controller: stokController,
            decoration: InputDecoration(label: Text("Stok Produk")),
            keyboardType: TextInputType.number,
            validator: (value) {
              if (value!.isEmpty) {
                return 'Stok produk tidak boleh kosong';
              } else {
                return null;
              }
            },
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                if (index != null) {
                  prod![index].nama = namaController.text;
                  prod![index].foto = fotoController.text;
                  prod![index].harga = int.parse(hargaController.text);
                  prod![index].stok = int.parse(stokController.text);
                  getProd();
                  Navigator.pop(context);
                } else {
                  int idProd = prod!.length + 1;
                  prod!.add(
                    Product(
                      id: idProd,
                      nama: namaController.text,
                      foto: fotoController.text,
                      harga: int.parse(hargaController.text),
                      stok: int.parse(stokController.text),
                    ),
                  );
                  getProd();
                  Navigator.pop(context);
                }
              }
            },
            child: Text("Simpan"),
          ),
        ],
      ),
    );
  }
}
