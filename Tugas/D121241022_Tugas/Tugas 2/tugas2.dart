
void main() {
  // 1. Menyimpan daftar harga menggunakan Map
  Map<String, int> daftarHarga = {
    'Beras': 15000,
    'Minyak Goreng': 18000,
    'Gula': 14000,
    'Telur': 28000,
    'Mie Instan': 3500,
  };

  // 2. Menyimpan daftar belanjaan
  List<String> daftarBelanjaan = [
    'Beras',
    'Minyak Goreng',
    'Gula',
    'Telur',
    'Mie Instan',
  ];

  // Memanggil function untuk menghitung total belanja
  int totalBelanja = hitungTotal(daftarHarga, daftarBelanjaan);

  // 3. Menentukan diskon
  double diskon = hitungDiskon(totalBelanja);

  // Menghitung nominal diskon
  double potonganHarga = totalBelanja * diskon;

  // 4. Menghitung total akhir
  double totalAkhir = totalBelanja - potonganHarga;

  // Menampilkan hasil
  print('===== STRUK BELANJA =====');

  print('\nDaftar Belanjaan:');

  for (String barang in daftarBelanjaan) {
    print('$barang : Rp${daftarHarga[barang]}');
  }

  print('\nTotal Belanja : Rp$totalBelanja');
  print('Diskon        : ${(diskon * 100).toStringAsFixed(0)}%');
  print('Potongan      : Rp${potonganHarga.toStringAsFixed(0)}');
  print('Total Akhir   : Rp${totalAkhir.toStringAsFixed(0)}');
}

// Function untuk menghitung total belanja
int hitungTotal(
    Map<String, int> harga,
    List<String> belanjaan) {
  int total = 0;

  for (String barang in belanjaan) {
    total += harga[barang] ?? 0;
  }

  return total;
}

// Function untuk menentukan diskon
double hitungDiskon(int totalBelanja) {
  if (totalBelanja >= 100000) {
    return 0.20;
  } else if (totalBelanja >= 50000) {
    return 0.10;
  } else if (totalBelanja >= 25000) {
    return 0.05;
  } else {
    return 0.0;
  }
}