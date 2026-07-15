import 'package:flutter/material.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  static List<Map<String, String>> bookingList = [];

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Riwayat Booking"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,

        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            tooltip: "Hapus Riwayat",
            onPressed: () {
              if (HistoryPage.bookingList.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Riwayat masih kosong"),
                  ),
                );
                return;
              }

              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Hapus Riwayat"),
                  content: const Text(
                    "Apakah Anda yakin ingin menghapus semua riwayat booking?",
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text("Batal"),
                    ),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          HistoryPage.bookingList.clear();
                        });

                        Navigator.pop(context);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Riwayat berhasil dihapus"),
                          ),
                        );
                      },
                      child: const Text("Hapus"),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),

      body: HistoryPage.bookingList.isEmpty
          ? const Center(
              child: Text(
                "Belum ada riwayat booking",
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
            )          : ListView.builder(
              itemCount: HistoryPage.bookingList.length,
              itemBuilder: (context, index) {
                final data = HistoryPage.bookingList[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.green,
                      child: Icon(
                        Icons.sports_soccer,
                        color: Colors.white,
                      ),
                    ),
                    title: Text(
                      data["lapangan"] ?? "",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Nama : ${data["nama"] ?? "-"}"),
                          Text("No. HP : ${data["hp"] ?? "-"}"),
                          Text("Tanggal : ${data["tanggal"] ?? "-"}"),
                          Text("Jam : ${data["jam"] ?? "-"}"),
                          Text("Total : ${data["total"] ?? "-"}"),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}