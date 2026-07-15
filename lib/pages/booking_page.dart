import 'package:flutter/material.dart';
import 'history_page.dart';

class BookingPage extends StatefulWidget {
  final String namaLapangan;
  final String harga;
  final String gambar;

  const BookingPage({
    super.key,
    required this.namaLapangan,
    required this.harga,
    required this.gambar,
  });

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final TextEditingController namaController = TextEditingController();
  final TextEditingController hpController = TextEditingController();

  DateTime? tanggal;
  TimeOfDay? jam;

  int durasi = 1;

  String metodePembayaran = "Cash";

  int hargaPerJam = 0;

  @override
  void initState() {
    super.initState();

    hargaPerJam = int.parse(
      widget.harga
          .replaceAll("Rp", "")
          .replaceAll(".", "")
          .replaceAll(" / jam", "")
          .trim(),
    );
  }

  Future<void> pilihTanggal() async {
    final hasil = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
    );

    if (hasil != null) {
      setState(() {
        tanggal = hasil;
      });
    }
  }

  Future<void> pilihJam() async {
    final hasil = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (hasil != null) {
      setState(() {
        jam = hasil;
      });
    }
  }

  int get totalHarga => hargaPerJam * durasi;

  @override
  Widget build(BuildContext context) {    return Scaffold(
      appBar: AppBar(
        title: const Text("Booking Lapangan"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            // Gambar Lapangan
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              child: Image.asset(
                widget.gambar,
                width: double.infinity,
                height: 230,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        widget.namaLapangan,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        widget.harga,
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Divider(height: 30),

                      const Text(
                        "Fasilitas",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),

                      const SizedBox(height: 15),

if (widget.namaLapangan == "Arena Futsal Indoor") ...[
  _fasilitas("Lantai vinyl anti slip"),
  _fasilitas("Pencahayaan LED terang"),
  _fasilitas("Ruang ganti"),
  _fasilitas("Area parkir luas"),
],

if (widget.namaLapangan == "Arena Futsal Outdoor") ...[
  _fasilitas("Lantai vinyl anti slip"),
  _fasilitas("Pencahayaan LED terang"),
  _fasilitas("Kantin"),
  _fasilitas("Area parkir luas"),
],

if (widget.namaLapangan == "Arena Futsal VIP") ...[
  _fasilitas("Lantai vinyl standar FIFA"),
  _fasilitas("Ruang ganti VIP"),
  _fasilitas("Tribun penonton"),
  _fasilitas("AC & ruang tunggu"),
  _fasilitas("Loker penyimpanan"),
  _fasilitas("Area parkir VIP"),
],
                      const SizedBox(height:25),

                      TextField(
                        controller: namaController,
                        decoration: const InputDecoration(
                          labelText: "Nama Pemesan",
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person),
                        ),
                      ),

                      const SizedBox(height:15),

                      TextField(
                        controller: hpController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: "Nomor HP",
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.phone),
                        ),
                      ),                      const SizedBox(height: 15),

                     Row(
  children: [
    const Icon(Icons.calendar_today, color: Colors.green),
    const SizedBox(width: 10),

    Expanded(
      child: Text(
        tanggal == null
            ? "Pilih Tanggal"
            : "${tanggal!.day}/${tanggal!.month}/${tanggal!.year}",
      ),
    ),

    SizedBox(
      width: 100,
      child: ElevatedButton(
        onPressed: pilihTanggal,
        child: const Text("Pilih"),
      ),
    ),
  ],
),
                      const SizedBox(height: 10),

                      Row(
  children: [
    const Icon(Icons.access_time, color: Colors.green),
    const SizedBox(width: 10),

    Expanded(
      child: Text(
        jam == null ? "Pilih Jam" : jam!.format(context),
      ),
    ),

    SizedBox(
      width: 100,
      child: ElevatedButton(
        onPressed: pilihJam,
        child: const Text("Pilih"),
      ),
    ),
  ],
),

                      const SizedBox(height: 20),

                      DropdownButtonFormField<int>(
                        value: durasi,
                        decoration: const InputDecoration(
                          labelText: "Durasi Sewa",
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(value: 1, child: Text("1 Jam")),
                          DropdownMenuItem(value: 2, child: Text("2 Jam")),
                          DropdownMenuItem(value: 3, child: Text("3 Jam")),
                          DropdownMenuItem(value: 4, child: Text("4 Jam")),
                        ],
                        onChanged: (value) {
                          setState(() {
                            durasi = value!;
                          });
                        },
                      ),

                      const SizedBox(height: 20),

                      DropdownButtonFormField<String>(
                        value: metodePembayaran,
                        decoration: const InputDecoration(
                          labelText: "Metode Pembayaran",
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: "Cash",
                            child: Text("Cash"),
                          ),
                          DropdownMenuItem(
                            value: "Transfer Bank",
                            child: Text("Transfer Bank"),
                          ),
                          DropdownMenuItem(
                            value: "QRIS",
                            child: Text("QRIS"),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            metodePembayaran = value!;
                          });
                        },
                      ),

                      const SizedBox(height: 25),

                      Text(
                        "Total Harga",
                        style: TextStyle(
                          color: Colors.grey[700],
                        ),
                      ),

                      Text(
                        "Rp$totalHarga",
                        style: const TextStyle(
                          fontSize: 28,
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 25),

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                          ),
                        onPressed: () {

  if (namaController.text.trim().isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Nama pemesan harus diisi!"),
        backgroundColor: Colors.red,
      ),
    );
    return;
  }

  if (hpController.text.trim().isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Nomor HP harus diisi!"),
        backgroundColor: Colors.red,
      ),
    );
    return;
  }

  if (tanggal == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Silakan pilih tanggal booking!"),
        backgroundColor: Colors.red,
      ),
    );
    return;
  }

 if (jam == null) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Silakan pilih jam booking!"),
      backgroundColor: Colors.red,
    ),
  );
  return;
}

// TAMBAHKAN DI SINI
HistoryPage.bookingList.add({
  "lapangan": widget.namaLapangan,
  "nama": namaController.text,
  "hp": hpController.text,
  "tanggal": tanggal == null
      ? "-"
      : "${tanggal!.day}/${tanggal!.month}/${tanggal!.year}",
  "jam": jam == null ? "-" : jam!.format(context),
  "total": "Rp$totalHarga",
});

showDialog(
    context: context,
    builder: (context) => AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      title: const Row(
        children: [
          Icon(
            Icons.check_circle,
            color: Colors.green,
            size: 35,
          ),
          SizedBox(width: 10),
          Text("Booking Berhasil"),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Nama : ${namaController.text}"),
          const SizedBox(height: 8),
          Text("Lapangan : ${widget.namaLapangan}"),
          const SizedBox(height: 8),
          Text(
            "Tanggal : ${tanggal == null ? '-' : '${tanggal!.day}/${tanggal!.month}/${tanggal!.year}'}",
          ),
          const SizedBox(height: 8),
          Text(
            "Jam : ${jam == null ? '-' : jam!.format(context)}",
          ),
          const SizedBox(height: 8),
          Text("Durasi : $durasi Jam"),
          const SizedBox(height: 8),
          Text("Pembayaran : $metodePembayaran"),
          const Divider(),
          Text(
            "Total : Rp$totalHarga",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.green,
              fontSize: 18,
            ),
          ),
        ],
      ),
      actions: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text("OK"),
        ),
      ],
    ),
  );
},
                          child: const Text(
                            "KONFIRMASI BOOKING",
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
        );
  }

  Widget _fasilitas(String teks) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle,
            color: Colors.green,
          ),
          const SizedBox(width: 10),
          Text(teks),
        ],
      ),
    );
  }
}