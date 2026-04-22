class Dessert {
  final String nama;
  final String deskripsi;
  final String gambar;
  final String waktu;
  final String porsi;
  final String tingkat;
  final List<Map<String, String>> bahan;
  final List<String> langkah;

  Dessert({
    required this.nama,
    required this.deskripsi,
    required this.gambar,
    required this.waktu,
    required this.porsi,
    required this.tingkat,
    required this.bahan,
    required this.langkah,
  });
}

List<Dessert> dessertList = [
  Dessert(
    nama: "Strawberry Panna Cotta",
    deskripsi:
        "Panna cotta lembut dengan rasa strawberry yang ringan dan segar.",
    gambar: "assets/images/panna_cotta.jpg",
    waktu: "15 min + 4h chill",
    porsi: "3 - 4 People",
    tingkat: "Easy",
    bahan: [
      {"name": "Susu cair", "qty": "200 ml"},
      {"name": "Whipping cream", "qty": "200 ml"},
      {"name": "Gula", "qty": "3 sdm"},
      {"name": "Strawberry (haluskan/blender)", "qty": "150 gram"},
      {"name": "Gelatin bubuk", "qty": "1 sdt"},
      {"name": "Air putih (untuk gelatin)", "qty": "2 sdm"},
      {"name": "Vanilla extract", "qty": "1/2 sdt"},
    ],
    langkah: [
      "Siapkan gelatin, kemudian campurkan gelatin dengan air, diamkan 5–10 menit sampai mengembang.",
      "Panaskan susu, whipping cream, dan gula hingga hangat.",
      "Masukkan gelatin dan aduk hingga larut.",
      "Tambahkan puree strawberry dan vanila, lalu aduk rata.",
      "Tuang ke dalam cetakan dan dinginkan selama 4 jam hingga mengeras.",
    ],
  ),
  Dessert(
    nama: "Chocolate Cake",
    deskripsi: "Kue cokelat yang lembut dan lezat.",
    gambar: "assets/images/chocolate_cake.jpg",
    waktu: "45 min",
    porsi: "6 - 8 Pieces",
    tingkat: "Medium",
    bahan: [
      {"name": "Tepung terigu", "qty": "200 gram"},
      {"name": "Gula pasir", "qty": "150 gram"},
      {"name": "Cokelat bubuk", "qty": "50 gram"},
      {"name": "Telur", "qty": "2 butir"},
      {"name": "Susu cair", "qty": "200 ml"},
      {"name": "Baking powder", "qty": "1 sdt"},
    ],
    langkah: [
      "Campurkan bahan kering dalam satu wadah.",
      "Masukkan telur dan susu, lalu aduk hingga rata.",
      "Tuang adonan ke dalam loyang.",
      "Panggang pada suhu 180°C selama 35–45 menit.",
      "Angkat dan dinginkan sebelum disajikan.",
    ],
  ),
  Dessert(
    nama: "Pancake",
    deskripsi: "Pancake lembut dan mudah dibuat.",
    gambar: "assets/images/pancake.jpg",
    waktu: "20 min",
    porsi: "3 - 4 People",
    tingkat: "Easy",
    bahan: [
      {"name": "Tepung terigu", "qty": "200 gram"},
      {"name": "Susu cair", "qty": "250 ml"},
      {"name": "Telur", "qty": "1 butir"},
      {"name": "Gula", "qty": "2 sdm"},
      {"name": "Mentega", "qty": "1 sdm"},
    ],
    langkah: [
      "Campurkan semua bahan hingga adonan halus.",
      "Panaskan teflon dengan sedikit mentega.",
      "Tuang adonan dan masak hingga muncul gelembung.",
      "Balik pancake dan masak hingga matang.",
      "Sajikan dengan madu atau sirup.",
    ],
  ),
  Dessert(
    nama: "Donat",
    deskripsi: "Donat empuk dengan topping manis.",
    gambar: "assets/images/donut.jpg",
    waktu: "1 jam",
    porsi: "8 - 10 Buah",
    tingkat: "Medium",
    bahan: [
      {"name": "Tepung terigu", "qty": "250 gram"},
      {"name": "Gula pasir", "qty": "50 gram"},
      {"name": "Ragi instan", "qty": "1 sdt"},
      {"name": "Telur", "qty": "1 butir"},
      {"name": "Susu hangat", "qty": "150 ml"},
      {"name": "Mentega", "qty": "2 sdm"},
    ],
    langkah: [
      "Campurkan tepung, gula, dan ragi.",
      "Tambahkan telur dan susu, lalu uleni hingga kalis.",
      "Diamkan adonan selama 30 menit hingga mengembang.",
      "Bentuk donat dan diamkan kembali.",
      "Goreng hingga berwarna keemasan dan beri topping.",
    ],
  ),
  Dessert(
    nama: "Puding Cokelat",
    deskripsi: "Puding manis dan lembut dengan rasa cokelat.",
    gambar: "assets/images/pudding.jpg",
    waktu: "15 min + 2h chill",
    porsi: "4 - 5 Cup",
    tingkat: "Easy",
    bahan: [
      {"name": "Agar-agar cokelat", "qty": "1 bungkus"},
      {"name": "Susu cair", "qty": "500 ml"},
      {"name": "Gula pasir", "qty": "3 sdm"},
      {"name": "Cokelat bubuk", "qty": "1 sdm"},
    ],
    langkah: [
      "Campurkan semua bahan dalam panci.",
      "Masak sambil diaduk hingga mendidih.",
      "Tuang ke dalam cetakan.",
      "Dinginkan hingga mengeras.",
      "Sajikan dalam keadaan dingin.",
    ],
  ),
];
