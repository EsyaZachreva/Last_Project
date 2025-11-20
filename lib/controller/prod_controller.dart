import '../models/prod_model.dart';

class CrudController {
  final List<Product> prod = [
    Product(
      id: 1,
      nama: "Tanchjim Bunny DSP In Ear Monitor",
      foto: '../assets/images/Bunny_DSP.jpeg',
      harga: 350000,
      stok: 10,
    ),
    Product(
      id: 2,
      nama: "Mic BM-800",
      foto: '../assets/images/BM800.jpg',
      harga: 150000,
      stok: 25,
    ),
    Product(
      id: 3,
      nama: "Scarlett 2i2",
      foto: '../assets/images/Scarrlet_2i2.jpg',
      harga: 2300000,
      stok: 5,
    ),
    Product(
      id: 4,
      nama: "Polytron PMA 9527",
      foto: '../assets/images/PMA9527.webp',
      harga: 950000,
      stok: 10,
    ),
  ];
}
