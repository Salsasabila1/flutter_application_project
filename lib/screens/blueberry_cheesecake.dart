import 'package:flutter/material.dart';

class BlueberryCheesecake extends StatelessWidget {
  const BlueberryCheesecake({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // luar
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
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          "assets/images/cheesecake.png",
          height: 300,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  // TITLE
  Widget titleSection() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        "Blueberry Cheesecake",
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Color(0xFF8B0000),
        ),
      ),
    );
  }

  // INFO
  Widget infoSection() {
    Widget box(IconData icon, String title, String subtitle) {
      return Expanded(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black26),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              Icon(icon, size: 22),
              const SizedBox(height: 4),
              Text(title, style: const TextStyle(fontSize: 11)),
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
          box(Icons.access_time, "Time", "15m + 4h"),
          box(Icons.restaurant, "Serving", "6-8"),
          box(Icons.track_changes, "Level", "Medium"),
        ],
      ),
    );
  }

  // INGREDIENT
  Widget ingredientSection() {
    Widget item(String name, String value) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                item("Biskuit Marie", "150 gr"),
                item("Mentega leleh", "75 gr"),
                item("Cream cheese", "250 gr"),
                item("Whipping cream", "100 ml"),
                item("Gula", "100 gr"),
                item("Blueberry", "150 gr"),
                item("Vanilla extract", "1 sdt"),
                item("Air lemon", "1 sdt"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // HOW TO COOK
  Widget howToCook() {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "How to cook",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF8B0000),
            ),
          ),
          SizedBox(height: 10),

          Text("1. Buat base"),
          Text("• Biskuit + mentega"),
          Text("• Simpan 20-30 menit"),

          SizedBox(height: 8),

          Text("2. Buat filling"),
          Text("• Cream cheese + gula"),
          Text("• Tambahkan cream & vanilla"),

          SizedBox(height: 8),

          Text("3. Saus blueberry"),
          Text("• Masak blueberry + gula + lemon"),

          SizedBox(height: 8),

          Text("4. Penyajian"),
          Text("• Tuang saus di atas cheesecake"),
        ],
      ),
    );
  }
}
