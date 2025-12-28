import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'O\'zbekiston Obidalari',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const PlacesListPage(),
    );
  }
}

class Place {
  final String name;
  final String location;
  final String description;
  final String imagePath; // O'zgardi: imageUrl emas, imagePath

  Place({
    required this.name,
    required this.location,
    required this.description,
    required this.imagePath,
  });
}

// MA'LUMOTLAR (Endi assets papkasidan olinadi)
final List<Place> places = [
  Place(
    name: "Registon Maydoni",
    location: "Samarqand",
    imagePath: "assets/registan.jpg", // Rasm nomi aniq shunday bo'lishi kerak
    description: "Registon — Samarqandning yuragi. Bu maydonda uchta mashhur madrasa joylashgan: Ulug‘bek madrasasi, Sherdor madrasasi va Tilla-Qori madrasasi.",
  ),
  Place(
    name: "Ichan Qal'a",
    location: "Xiva",
    imagePath: "assets/xiva.jpg",
    description: "Ichan Qal'a — Xiva shahridagi ochiq osmon ostidagi muzey. Baland devorlar bilan o‘ralgan qadimiy shahar.",
  ),
  Place(
    name: "Ark Qal'asi",
    location: "Buxoro",
    imagePath: "assets/buxoro.jpg",
    description: "Ark — Buxoro amirlarining qadimiy qarorgohi. Rivoyatlarga ko‘ra, bu qal'a afsonaviy qahramon Siyovush tomonidan qurilgan.",
  ),
  Place(
    name: "Shohizinda Majmuasi",
    location: "Samarqand",
    imagePath: "assets/shohizinda.jpg",
    description: "Shohizinda — 'Tirik shoh' degan ma'noni anglatadi. Bu joy o‘zining betakror moviy koshinlari bilan mashhur.",
  ),
  Place(
    name: "Oq Saroy",
    location: "Shahrisabz",
    imagePath: "assets/oqsaroy.jpg",
    description: "Oq Saroy — Amir Temur tomonidan qurdirilgan eng hashamatli saroy.",
  ),
];

class PlacesListPage extends StatelessWidget {
  const PlacesListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("O'zbekiston Obidalari", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: places.length,
        padding: const EdgeInsets.all(12),
        itemBuilder: (context, index) {
          final place = places[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PlaceDetailPage(place: place),
                ),
              );
            },
            child: Card(
              elevation: 4,
              margin: const EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 200,
                    width: double.infinity,
                    // O'ZGARDI: Image.network emas, Image.asset
                    child: Image.asset(
                      place.imagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[300],
                          child: const Center(child: Text("Rasm topilmadi", style: TextStyle(color: Colors.red))),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          place.name,
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            const Icon(Icons.location_on, color: Colors.teal, size: 18),
                            const SizedBox(width: 5),
                            Text(
                              place.location,
                              style: TextStyle(color: Colors.grey[600], fontSize: 16),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class PlaceDetailPage extends StatelessWidget {
  final Place place;

  const PlaceDetailPage({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300.0,
            floating: false,
            pinned: true,
            backgroundColor: Colors.teal,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(place.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    shadows: [Shadow(color: Colors.black, blurRadius: 10)],
                  )
              ),
              // O'ZGARDI: Image.asset
              background: Image.asset(
                place.imagePath,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.location_pin, color: Colors.teal, size: 24),
                      const SizedBox(width: 8),
                      Text(
                        "${place.location}, O'zbekiston",
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.teal),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Tarixi va Tavsifi",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const Divider(thickness: 2),
                  const SizedBox(height: 10),
                  Text(
                    place.description,
                    style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.black87),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}