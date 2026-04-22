import 'package:flutter/material.dart';

class Banana extends StatelessWidget {
  const Banana({super.key});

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
          "assets/images/banana.png",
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
              "Banana Dessert",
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
          box(Icons.access_time, "Cooking time", "20 min"),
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
                item("Pisang matang (potong tipis)", "4 buah"),
                item("Biskuit (yang diancurkan)", "150 gr"),
                item("Mentega leleh", "80 gr"),
                item("Whipping cream", "250"),
                item("Gula halus", "2 sdt"),
                item("Cream cheesecake", " 200 gr"),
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
          Text("1. Base (lapisan bawah)"),
          Text("• Campur biskuit halus dengan mentega."),
          Text("• Masukkan ke dalam cup, tekan sedikit."),
          SizedBox(height: 10),
          Text("2. Krim"),
          Text("•Kocok whipping cream + gula + vanila sampai lembut."),
          Text("•Tambahkan cream cheese (jika pakai), aduk sampai halus."),
          SizedBox(height: 10),
          Text("3. Susun layer"),
          Text(
            "• Dalam cup:Lapisan biskuit, Lapisan krim, Irisan pisang, Taburan biskuit lagi, Krim lagi di atas",
          ),
          Text("• Ulangi sesuai tinggi cup."),
          SizedBox(height: 10),
          Text("4. Finishing"),
          Text("• Tambahkan irisan pisang di atas"),
          Text("• Taburi remahan biskuit"),
          SizedBox(height: 10),
          Text("5. Dinginkan"),
          Text("• Simpan di kulkas ±1–2 jam sebelum disajikan"),
        ],
      ),
    );
  }
}
