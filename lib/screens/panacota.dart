import 'package:flutter/material.dart';

class Panacota extends StatelessWidget {
  const Panacota({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 0, 0, 0),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: Container(
              color: const Color(0xFFF3F3F3),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    header(context),
                    imageBanner(),
                    titleSection(),
                    infoSection(),
                    ingredientSection(),
                    howToCook(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // HEADER
  Widget header(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      color: const Color(0xFF8B0000),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          const Spacer(),
          Image.asset("assets/images/logo-w.png", height: 36),
          const Spacer(),
          const Icon(Icons.favorite_border, color: Colors.white),
        ],
      ),
    );
  }

  // IMAGE
  Widget imageBanner() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.asset(
          "assets/images/panacota.png",
          height: 340,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  // TITLE
  Widget titleSection() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              "Strawberry Panna Cotta",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF8B0000),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF8B0000)),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.favorite, color: Color(0xFF8B0000)),
          ),
        ],
      ),
    );
  }

  // INFO
  Widget infoSection() {
    Widget box(IconData icon, String title, String subtitle) {
      return Expanded(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black26),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(icon, size: 24),
              const SizedBox(height: 6),
              Text(title, style: const TextStyle(fontSize: 12)),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          box(Icons.access_time, "Cooking time", "15 min + 4h"),
          box(Icons.restaurant, "Serving", "3-4 People"),
          box(Icons.track_changes, "Difficulty", "Easy"),
        ],
      ),
    );
  }

  // INGREDIENT
  Widget ingredientSection() {
    Widget item(String name, String value) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.black26)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Text(name), Text(value)],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Ingredients",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF8B0000),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black26),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                item("Susu cair", "200 ml"),
                item("Whipping cream", "200 ml"),
                item("Gula", "3 sdm"),
                item("Strawberry", "150 gr"),
                item("Gelatin bubuk", "1 sdt"),
                item("Air putih", "2 sdm"),
                item("Vanilla extract", "1/2 sdt"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // HOW TO COOK
  Widget howToCook() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "How to cook",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF8B0000),
            ),
          ),
          SizedBox(height: 10),
          Text("1. Siapkan gelatin"),
          Text("• Campurkan gelatin dengan air, diamkan 5–10 menit"),
          SizedBox(height: 10),
          Text("2. Haluskan strawberry"),
          Text("• Blender sampai halus"),
          SizedBox(height: 10),
          Text("3. Panaskan campuran"),
          Text("• Susu + cream + gula"),
          Text("• Jangan sampai mendidih"),
          SizedBox(height: 10),
          Text("4. Campurkan semua"),
          Text("• Tambahkan strawberry"),
          Text("• Masukkan gelatin & vanilla"),
          SizedBox(height: 10),
          Text("5. Cetak & dinginkan"),
          Text("• Simpan di kulkas 3–4 jam"),
        ],
      ),
    );
  }
}
