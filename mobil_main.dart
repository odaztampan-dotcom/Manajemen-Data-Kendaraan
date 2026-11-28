import 'package:flutter/material.dart';
import 'package:aplikasitest1/displayDataCRUD/mobil_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Manajemen Kendaraan',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  // List untuk menyimpan data kendaraan sementara
  List<Kendaraan> daftarKendaraan = [
    Kendaraan(
      id: 1,
      namaKendaraan: 'Avanza',
      merekMobil: 'Toyota',
      tahunKendaraan: 2022,
      nomorPolisi: 'L 1234 AB',
    ),
    Kendaraan(
      id: 2,
      namaKendaraan: 'Brio',
      merekMobil: 'Honda',
      tahunKendaraan: 2023,
      nomorPolisi: 'L 5678 CD',
    ),
  ];

  // Fungsi menampilkan form tambah data
  void tambahKendaraan() {
    tampilkanForm();
  }

  // Fungsi menampilkan form
  void tampilkanForm({Kendaraan? kendaraan}) {

    final namaController = TextEditingController(
      text: kendaraan?.namaKendaraan ?? '',
    );

    final merekController = TextEditingController(
      text: kendaraan?.merekMobil ?? '',
    );

    final tahunController = TextEditingController(
      text: kendaraan?.tahunKendaraan.toString() ?? '',
    );

    final polisiController = TextEditingController(
      text: kendaraan?.nomorPolisi ?? '',
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            kendaraan == null
                ? 'Tambah Kendaraan'
                : 'Edit Kendaraan',
          ),

          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: namaController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Kendaraan',
                  ),
                ),

                TextField(
                  controller: merekController,
                  decoration: const InputDecoration(
                    labelText: 'Merek Mobil',
                  ),
                ),

                TextField(
                  controller: tahunController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Tahun Kendaraan',
                  ),
                ),

                TextField(
                  controller: polisiController,
                  decoration: const InputDecoration(
                    labelText: 'Nomor Polisi',
                  ),
                ),
              ],
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Batal'),
            ),

            ElevatedButton(
              onPressed: () {
                if (namaController.text.isEmpty ||
                    merekController.text.isEmpty ||
                    tahunController.text.isEmpty ||
                    polisiController.text.isEmpty) {
                  return;
                }

                setState(() {
                  if (kendaraan == null) {
                    // Menambahkan data baru
                    daftarKendaraan.add(
                      Kendaraan(
                        id: daftarKendaraan.length + 1,
                        namaKendaraan: namaController.text,
                        merekMobil: merekController.text,
                        tahunKendaraan:
                            int.parse(tahunController.text),
                        nomorPolisi: polisiController.text,
                      ),
                    );
                  } else {
                    // Mengubah data kendaraan
                    kendaraan.namaKendaraan =
                        namaController.text;

                    kendaraan.merekMobil =
                        merekController.text;

                    kendaraan.tahunKendaraan =
                        int.parse(tahunController.text);

                    kendaraan.nomorPolisi =
                        polisiController.text;
                  }
                });

                Navigator.pop(context);
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  // Fungsi menghapus data
  void hapusKendaraan(int index) {
    setState(() {
      daftarKendaraan.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Manajemen Kendaraan',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: daftarKendaraan.isEmpty
          ? const Center(
              child: Text('Belum ada data kendaraan'),
            )
          : ListView.builder(
              itemCount: daftarKendaraan.length,
              itemBuilder: (context, index) {
                final kendaraan =
                    daftarKendaraan[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: const Icon(
                      Icons.directions_car,
                      color: Colors.blue,
                      size: 40,
                    ),

                    title: Text(
                      kendaraan.namaKendaraan,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Text(
                      'Merek: ${kendaraan.merekMobil}\n'
                      'Tahun: ${kendaraan.tahunKendaraan}\n'
                      'Nomor Polisi: ${kendaraan.nomorPolisi}',
                    ),

                    isThreeLine: true,

                    trailing: PopupMenuButton(
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'edit',
                          child: Text('Edit'),
                        ),
                        const PopupMenuItem(
                          value: 'hapus',
                          child: Text('Hapus'),
                        ),
                      ],

                      onSelected: (value) {
                        if (value == 'edit') {
                          tampilkanForm(
                            kendaraan: kendaraan,
                          );
                        } else if (value == 'hapus') {
                          hapusKendaraan(index);
                        }
                      },
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: tambahKendaraan,
        child: const Icon(Icons.add),
      ),
    );
  }
} 