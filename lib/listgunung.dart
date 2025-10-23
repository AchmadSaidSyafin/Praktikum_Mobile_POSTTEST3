import 'package:flutter/material.dart';

class MountainScreen extends StatelessWidget {
  const MountainScreen({super.key});

  final List<Map<String, dynamic>> mountains = const [
    {
      "name": "Gunung Bromo",
      "location": "Jawa Timur",
      "days": "1-2 hari",
      "height": "2,329 m",
      "rating": "4.8",
      "level": "Mudah",
      "image": "assets/images/gbromo.jpg"
    },
    {
      "name": "Gunung Rinjani",
      "location": "Lombok, NTB",
      "days": "3-4 hari",
      "height": "3,726 m",
      "rating": "4.9",
      "level": "Sulit",
      "image": "assets/images/grinjani.jpg"
    },
    {
      "name": "Gunung Semeru",
      "location": "Jawa Timur",
      "days": "3-4 hari",
      "height": "3,676 m",
      "rating": "4.7",
      "level": "Sulit",
      "image": "assets/images/gsemeru.jpg"
    },
    {
      "name": "Gunung Merapi",
      "location": "Yogyakarta",
      "days": "2-3 hari",
      "height": "2,930 m",
      "rating": "4.6",
      "level": "Sedang",
      "image": "assets/images/gmerapi.jpg"
    },
    {
      "name": "Gunung Merbabu",
      "location": "Jawa Tengah",
      "days": "2-3 hari",
      "height": "3,145 m",
      "rating": "4.5",
      "level": "Sedang",
      "image": "assets/images/gmerbabu.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Gunung Indonesia",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: "Cari gunung atau lokasi...",
                prefixIcon: const Icon(Icons.search),
                contentPadding:
                const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Filter Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buildFilterButton("Semua", true),
                buildFilterButton("Mudah", false),
                buildFilterButton("Sedang", false),
                buildFilterButton("Sulit", false),
              ],
            ),

            const SizedBox(height: 16),

            // List Gunung
            Expanded(
              child: ListView.builder(
                itemCount: mountains.length,
                itemBuilder: (context, index) {
                  final mountain = mountains[index];
                  return buildMountainCard(mountain);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildFilterButton(String text, bool isSelected) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: isSelected ? Colors.green : Colors.grey.shade200,
            foregroundColor: isSelected ? Colors.white : Colors.black,
            padding: const EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {},
          child: Text(text),
        ),
      ),
    );
  }

  Widget buildMountainCard(Map<String, dynamic> mountain) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              bottomLeft: Radius.circular(12),
            ),
            child: Stack(
              children: [
                Image.asset(
                  mountain["image"],
                  width: 120,
                  height: 100,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      mountain["level"],
                      style:
                      const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(mountain["name"],
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on,
                          size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(mountain["location"],
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 13)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.access_time,
                          size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(mountain["days"],
                          style: const TextStyle(
                              color: Colors.grey, fontSize: 13)),
                      const Spacer(),
                      Text(mountain["height"],
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 12,
                              fontWeight: FontWeight.w500)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 14, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(mountain["rating"],
                          style:
                          const TextStyle(fontWeight: FontWeight.w500)),
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
