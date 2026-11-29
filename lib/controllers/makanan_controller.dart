import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uas_mobile_dev/models/makanan_model.dart';
import 'package:uas_mobile_dev/models/transaksi_model.dart';

class MakananController extends GetxController {
  // Persentase PPN 5% sesuai ketentuan soal
  final double tarifPpn = 0.05;

  // Data dummy lokal (5 item sesuai lampiran soal)
  final List<MakananModel> daftarMakanan = [
    MakananModel(
      id: "MKN-01",
      namaMakanan: "Nasi Goreng Spesial",
      harga: 25000,
      deskripsi: "Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk.",
      gambar: "https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=400",
    ),
    MakananModel(
      id: "MKN-02",
      namaMakanan: "Ayam Bakar Madu",
      harga: 30000,
      deskripsi: "Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan.",
      gambar: "https://images.unsplash.com/photo-1598515214211-89d3c73ae83b?w=400",
    ),
    MakananModel(
      id: "MKN-03",
      namaMakanan: "Sate Ayam Madura",
      harga: 28000,
      deskripsi: "10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental.",
      gambar: "https://images.unsplash.com/photo-1529563021893-cc83c992d75d?w=400",
    ),
    MakananModel(
      id: "MKN-04",
      namaMakanan: "Mie Ayam Bakso",
      harga: 20000,
      deskripsi: "Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.",
      gambar: "https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=400",
    ),
    MakananModel(
      id: "MKN-05",
      namaMakanan: "Es Teh Manis Jumbo",
      harga: 8000,
      deskripsi: "Minuman teh melati segar dengan gula asli dan es batu kristal.",
      gambar: "https://images.unsplash.com/photo-1556679343-c7306c1976bc?w=400",
    ),
  ];

  // State pemesanan aktif
  var jumlahMakanan = 1.obs;
  var hargaSatuan = 0.obs;
  final TextEditingController txtNamaPemesan = TextEditingController();
  final TextEditingController txtTanggal = TextEditingController();

  // Daftar riwayat pembelian
  var riwayatTransaksi = <TransaksiModel>[].obs;

  // Getter perhitungan otomatis (Reaktif)
  int get subtotal => hargaSatuan.value * jumlahMakanan.value;
  int get nominalPpn => (subtotal * tarifPpn).round();
  int get totalBayar => subtotal + nominalPpn;

  void siapkanPesanan(MakananModel makanan) {
    hargaSatuan.value = makanan.harga;
    jumlahMakanan.value = 1;
    txtNamaPemesan.clear();
    txtTanggal.text = "23 November 2026";
  }

  void tambahQty() {
    jumlahMakanan.value++;
  }

  void kurangQty() {
    if (jumlahMakanan.value > 1) {
      jumlahMakanan.value--;
    }
  }

  String formatRupiah(int angka) {
    final str = angka.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      final posisiDariBelakang = str.length - i;
      buffer.write(str[i]);
      if (posisiDariBelakang > 1 && posisiDariBelakang % 3 == 1) {
        buffer.write('.');
      }
    }
    return "Rp $buffer";
  }

  void checkoutMakanan(MakananModel makanan) {
    if (txtNamaPemesan.text.trim().isEmpty || txtTanggal.text.trim().isEmpty) {
      Get.snackbar(
        "Data Belum Lengkap",
        "Nama pemesan dan tanggal pembelian wajib diisi!",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final int sub = subtotal;
    final int ppn = nominalPpn;
    final int total = totalBayar;
    final int qty = jumlahMakanan.value;
    final String nama = txtNamaPemesan.text.trim();
    final String tgl = txtTanggal.text.trim();

    final transaksiBaru = TransaksiModel(
      kodeBooking: "BK-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}",
      namaPemesan: nama,
      namaMakanan: makanan.namaMakanan,
      jumlahMakanan: qty,
      subtotal: sub,
      ppn: ppn,
      totalBayar: total,
      tanggalPembelian: tgl,
    );

    riwayatTransaksi.insert(0, transaksiBaru);

    Get.dialog(
      AlertDialog(
        title: const Text("Rincian Pembayaran"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Pemesan: $nama"),
            Text("Menu: ${makanan.namaMakanan} (${qty}x)"),
            const Divider(),
            Text("Subtotal: ${formatRupiah(sub)}"),
            Text("PPN (5%): ${formatRupiah(ppn)}"),
            const SizedBox(height: 6),
            Text(
              "Total Bayar: ${formatRupiah(total)}",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back(); // Tutup dialog
              Get.back(); // Kembali ke katalog
            },
            child: const Text("Selesai"),
          ),
        ],
      ),
      barrierDismissible: false,
    );
  }

  @override
  void onClose() {
    txtNamaPemesan.dispose();
    txtTanggal.dispose();
    super.onClose();
  }
}