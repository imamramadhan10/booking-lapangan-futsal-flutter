import 'package:flutter/material.dart';
import 'booking_page.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchController = TextEditingController();
  String keyword = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,

    appBar: AppBar(
  title: const Text(
    "Booking Lapangan",
    style: TextStyle(
      fontWeight: FontWeight.bold,
    ),
  ),
),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [Container(
  width: double.infinity,
  padding: const EdgeInsets.all(20),
  margin: const EdgeInsets.only(bottom: 20),
  decoration: BoxDecoration(
    gradient: const LinearGradient(
      colors: [
        Colors.green,
        Color(0xFF2E7D32),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.green.withOpacity(0.3),
        blurRadius: 10,
        offset: const Offset(0, 5),
      ),
    ],
  ),
  child: const Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Icon(
            Icons.sports_soccer,
            color: Colors.white,
            size: 35,
          ),
          SizedBox(width: 10),
          Text(
            "Selamat Datang",
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),

      SizedBox(height: 12),

      Text(
        "Booking Lapangan Futsal dengan mudah dan cepat.\nPilih lapangan favoritmu dan lakukan reservasi sekarang!",
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
          height: 1.5,
        ),
      ),
    ],
  ),
),

            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: "Cari Lapangan...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    keyword = value.toLowerCase();
                  });
                },
              ),
            ),

            if ("Arena Futsal Indoor".toLowerCase().contains(keyword))
              _lapanganCard(
                context,
                "Arena Futsal Indoor",
                "Indoor",
                "Rp100.000 / jam",
                "assets/images/test.png",
                Colors.green,
                "Tersedia",
              ),

            if ("Arena Futsal Outdoor".toLowerCase().contains(keyword))
              _lapanganCard(
                context,
                "Arena Futsal Outdoor",
                "Outdoor",
                "Rp120.000 / jam",
                "assets/images/indoor.png",
                Colors.orange,
                "Hampir Penuh",
              ),

            if ("Arena Futsal VIP".toLowerCase().contains(keyword))
              _lapanganCard(
                context,
                "Arena Futsal VIP",
                "VIP",
                "Rp150.000 / jam",
                "assets/images/vip.png",
                Colors.red,
                "Hanya Tersisa 1 Slot"
              ),

            const SizedBox(height: 20),

const SizedBox(height: 20),

const Text(
  "Booking Lapangan Futsal v1.0",
  style: TextStyle(color: Colors.grey),
),

],
),
),
);
  }

  Widget _lapanganCard(
    BuildContext context,
    String nama,
    String jenis,
    String harga,
    String gambar,
    Color statusColor,
    String status,
  ) {
    return Card(
      elevation: 6,
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(18),
            ),
            child: Image.asset(
              gambar,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  nama,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    const Icon(
                      Icons.sports_soccer,
                      color: Colors.green,
                    ),
                    const SizedBox(width: 8),
                    Text(jenis),
                  ],
                ),

                const SizedBox(height: 8),

                const Row(
                  children: [
                    Icon(Icons.star, color: Colors.orange),
                    SizedBox(width: 5),
                    Text("4.9"),
                  ],
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    Icon(Icons.circle, size: 12, color: statusColor),
                    const SizedBox(width: 8),
                    Text(
                      status,
                      style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                const Row(
                  children: [
                    Icon(Icons.access_time, color: Colors.blue),
                    SizedBox(width: 5),
                    Text("08.00 - 22.00"),
                  ],
                ),

                const SizedBox(height: 8),

                Text(
                  harga,
                  style: const TextStyle(
                    color: Colors.green,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BookingPage(
                            namaLapangan: nama,
                            harga: harga,
                            gambar: gambar,
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      "BOOKING SEKARANG",
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}