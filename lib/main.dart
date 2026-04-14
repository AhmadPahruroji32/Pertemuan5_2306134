import 'package:flutter/material.dart';
import 'Home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // membuat data produk
  final String name = "Iphone 17 Pro Max";
  final int price = 2000000;
  final String imageUrl =
      "https://cdn.mwave.com.au/images/400/apple_iphone_17_pro_max_256gb_cosmic_orange_ac89347_41674.jpg";
  final String description =
      "Iphone 17 Pro Max adalah smartphone terbaru dari Apple yang menawarkan performa tinggi, desain elegan, dan fitur canggih. Dengan layar Super Retina XDR yang besar, kamera ganda yang ditingkatkan, dan chipset A17 Bionic yang kuat, iPhone 17 Pro Max memberikan pengalaman pengguna yang luar biasa. Smartphone ini juga dilengkapi dengan baterai tahan lama dan dukungan 5G untuk konektivitas cepat. Dengan berbagai pilihan warna dan kapasitas penyimpanan, iPhone 17 Pro Max adalah pilihan sempurna bagi mereka yang mencari teknologi terbaru dalam dunia smartphone.";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //inisialisasi
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(
          name: name,
          imageUrl: imageUrl,
          price: price,
          description: description,
        ),
      },
    );
  }
}
