import 'package:flutter/material.dart';

class Brownies extends StatelessWidget {
  const Brownies({super.key});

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
          "assets/images/brownies.png",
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
              "Brownies",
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
          box(Icons.access_time, "Cooking time", "40-50 min"),
          box(Icons.restaurant, "Serving", "3-4 People"),
          box(Icons.track_changes, "Difficulty", "medium"),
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
                item("Cokelat batang", "150 gr"),
                item("Mentega", "100 gr"),
                item("Telur", "2 butir"),
                item("Gula pasir", "100 gr"),
                item("Tepung terigu", "80 gr"),
                item("garam", "1/2 sdt"),
                item("Vanilla extract", "1 sdt"),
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
          Text("1. Lelehkan coklat"),
          Text(
            "• Lelehkan cokelat dan mentega (bisa dengan cara tim atau microwave), kemudian aduk sampai halus.",
          ),
          SizedBox(height: 10),
          Text("2. Campur telur dan gula"),
          Text("• ocok telur dan gula sampai tercampur"),
          SizedBox(height: 10),
          Text("3. Gabungkan adonan"),
          Text("• Tuang cokelat leleh ke campuran telur dan aduk hingga rata."),
          Text(
            "• Tambahkan tepung, vanila, dan garam, kemudian aduk lagi hingga halus.",
          ),
          SizedBox(height: 10),
          Text("4. Panggang"),
          Text("• Tuang ke loyang."),
          Text("• Panggang di suhu 170°C selama ±25–30 menit."),
          SizedBox(height: 10),
          Text("5. Dinginkan & sajikan"),
          Text("• Dinginkan dulu sebelum dipotong supaya tidak hancur."),
        ],
      ),
    );
  }
}
