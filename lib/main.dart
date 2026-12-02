import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const SuperAppBitonic());
}

class SuperAppBitonic extends StatelessWidget {
  const SuperAppBitonic({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SuperApp Layanan & Bitonic Sort',
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: const Color(0xFFF4F7FB),
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF0284C7),
          secondary: Color(0xFF10B981),
        ),
      ),
      home: const ServiceGridPage(),
    );
  }
}

class ServiceItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Color secondaryColor;
  final String inputLabel;
  final String inputHint;
  final List<String> options;

  const ServiceItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.secondaryColor,
    required this.inputLabel,
    required this.inputHint,
    required this.options,
  });
}

class ServiceGridPage extends StatefulWidget {
  const ServiceGridPage({super.key});

  @override
  State<ServiceGridPage> createState() => _ServiceGridPageState();
}

class _ServiceGridPageState extends State<ServiceGridPage> {
  final List<ServiceItem> _services = const [
    ServiceItem(
      title: 'Pesan Food',
      subtitle: 'Antar makanan cepat',
      icon: Icons.restaurant_rounded,
      color: Color(0xFFF97316),
      secondaryColor: Color(0xFFEA580C),
      inputLabel: 'Alamat Pengantaran Makanan',
      inputHint: 'Contoh: Jl. Sudirman No. 12',
      options: ['Nasi Goreng Spesial', 'Ayam Geprek Sambal', 'Mie Ayam Bakso'],
    ),
    ServiceItem(
      title: 'Ojek Motor',
      subtitle: 'Perjalanan praktis',
      icon: Icons.two_wheeler_rounded,
      color: Color(0xFF10B981),
      secondaryColor: Color(0xFF059669),
      inputLabel: 'Lokasi Tujuan Ojek',
      inputHint: 'Contoh: Kampus Gedung B',
      options: ['Ojek Reguler', 'Ojek Hemat', 'Ojek Express'],
    ),
    ServiceItem(
      title: 'Taksi Mobil',
      subtitle: 'Nyaman ber-AC',
      icon: Icons.local_taxi_rounded,
      color: Color(0xFF0EA5E9),
      secondaryColor: Color(0xFF0284C7),
      inputLabel: 'Titik Jemput & Tujuan',
      inputHint: 'Contoh: Stasiun Kota',
      options: ['Mobil 4 Penumpang', 'Mobil XL (6 Kursi)', 'Mobil Premium'],
    ),
    ServiceItem(
      title: 'Kirim Paket',
      subtitle: 'Kurir instan',
      icon: Icons.local_shipping_rounded,
      color: Color(0xFF8B5CF6),
      secondaryColor: Color(0xFF7C3AED),
      inputLabel: 'Nama & Alamat Penerima',
      inputHint: 'Contoh: Budi - Perum Indah Blok C',
      options: ['Dokumen Kilat', 'Paket Sedang (Max 5kg)', 'Kargo Besar'],
    ),
    ServiceItem(
      title: 'Belanja Mart',
      subtitle: 'Kebutuhan harian',
      icon: Icons.shopping_bag_rounded,
      color: Color(0xFFEC4899),
      secondaryColor: Color(0xFFDB2777),
      inputLabel: 'Catatan Daftar Belanja',
      inputHint: 'Contoh: Beras 5kg, Minyak, Telur',
      options: ['Paket Sembako', 'Buah & Sayur Segar', 'Snack & Minuman'],
    ),
    ServiceItem(
      title: 'Apotek Sehat',
      subtitle: 'Tebus obat & vitamin',
      icon: Icons.local_pharmacy_rounded,
      color: Color(0xFFEF4444),
      secondaryColor: Color(0xFFDC2626),
      inputLabel: 'Nama Obat / Keluhan',
      inputHint: 'Contoh: Vitamin C & Paracetamol',
      options: ['Paket Vitamin Harian', 'Obat Demam & Flu', 'P3K & Masker'],
    ),
    ServiceItem(
      title: 'Pesan Tiket',
      subtitle: 'Bioskop & travel',
      icon: Icons.confirmation_number_rounded,
      color: Color(0xFFF59E0B),
      secondaryColor: Color(0xFFD97706),
      inputLabel: 'Nama Pemesan Tiket',
      inputHint: 'Contoh: Andi Pratama (2 Kursi)',
      options: ['Tiket Bioskop Premiere', 'Tiket Travel Antar Kota', 'Tiket Konser'],
    ),
    ServiceItem(
      title: 'Bayar Tagihan',
      subtitle: 'Listrik, air & pulsa',
      icon: Icons.receipt_long_rounded,
      color: Color(0xFF14B8A6),
      secondaryColor: Color(0xFF0D9488),
      inputLabel: 'Nomor Pelanggan / ID Meter',
      inputHint: 'Contoh: 53829104921',
      options: ['Token Listrik PLN', 'Tagihan Air PDAM', 'Paket Data Internet'],
    ),
    ServiceItem(
      title: 'Laundry Kilat',
      subtitle: 'Antar jemput pakaian',
      icon: Icons.local_laundry_service_rounded,
      color: Color(0xFF6366F1),
      secondaryColor: Color(0xFF4F46E5),
      inputLabel: 'Perkiraan Berat & Alamat',
      inputHint: 'Contoh: 4 Kg - Kost Melati',
      options: ['Cuci Kering Lipat', 'Cuci Setrika Kilat (6 Jam)', 'Cuci Bedcover'],
    ),
    ServiceItem(
      title: 'Servis Rumah',
      subtitle: 'Bersih & perbaikan',
      icon: Icons.home_repair_service_rounded,
      color: Color(0xFF84CC16),
      secondaryColor: Color(0xFF65A30D),
      inputLabel: 'Detail Kerusakan / Ruangan',
      inputHint: 'Contoh: Cuci AC 2 Unit',
      options: ['Cuci & Isi Freon AC', 'Cleaning Service Kamar', 'Perbaikan Listrik'],
    ),
  ];

  // Default 7 antrian awal agar setelah 1x order jadi 8 (pangkat 2)
  final List<int> _queueList = [47, 12, 89, 25, 63, 18, 74];

  bool _isPowerOfTwo(int n) => n > 0 && (n & (n - 1)) == 0;

  int _neededForNextPowerOfTwo(int n) {
    if (n == 0) return 2;
    int p = 2;
    while (p < n) {
      p *= 2;
    }
    return p - n;
  }

  Future<void> _openServiceDetail(ServiceItem service) async {
    final int? newQueueNumber = await Navigator.push<int>(
      context,
      MaterialPageRoute(
        builder: (context) => ServiceOrderDetailPage(service: service),
      ),
    );

    if (newQueueNumber != null) {
      setState(() {
        _queueList.add(newQueueNumber);
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          backgroundColor: const Color(0xFF0F172A),
          duration: const Duration(seconds: 3),
          content: Row(
            children: [
              const Icon(Icons.check_circle, color: Color(0xFF34D399)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Order "${service.title}" masuk! Antrian #$newQueueNumber',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }

  void _openBitonicPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BitonicHomePage(
          initialQueues: List<int>.from(_queueList),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isReady = _isPowerOfTwo(_queueList.length);
    final int needed = _neededForNextPowerOfTwo(_queueList.length);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER BANNER CERAH MODERN
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF0284C7),
                      Color(0xFF38BDF8),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0284C7).withValues(alpha: 0.25),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.grid_view_rounded,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'SUPERAPP LAYANAN',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.0,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Pilih layanan untuk membuat nomor antrian prioritas',
                            style: TextStyle(
                              color: Color(0xFFF0F9FF),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Daftar Layanan (10 Widget)',
                    style: TextStyle(
                      color: Color(0xFF0F172A),
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0F2FE),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Grid 2 × 5',
                      style: TextStyle(
                        color: Color(0xFF0284C7),
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // GRID 10 WIDGET KOTAK FULL GRADASI WARNA CERAH (2 x 5)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _services.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.18,
                ),
                itemBuilder: (context, index) {
                  final item = _services[index];
                  return Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => _openServiceDetail(item),
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              item.color,
                              item.secondaryColor,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: item.color.withValues(alpha: 0.32),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.25),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Icon(
                                    item.icon,
                                    color: Colors.white,
                                    size: 26,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.22),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    children: [
                                      Text(
                                        '#${index + 1}',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 11,
                                        ),
                                      ),
                                      const SizedBox(width: 2),
                                      const Icon(
                                        Icons.chevron_right_rounded,
                                        size: 14,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  item.subtitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.9),
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              // PANEL NOMOR ANTRIAN & TOMBOL MENUJU BITONIC SORT
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: isReady
                        ? const Color(0xFF10B981)
                        : const Color(0xFFCBD5E1),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0F172A).withValues(alpha: 0.06),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.confirmation_num_rounded,
                              color: isReady
                                  ? const Color(0xFF10B981)
                                  : const Color(0xFF0284C7),
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Antrian Masuk (${_queueList.length} Order)',
                              style: const TextStyle(
                                color: Color(0xFF0F172A),
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                        TextButton.icon(
                          onPressed: () => setState(() => _queueList.clear()),
                          icon: const Icon(Icons.refresh_rounded,
                              size: 16, color: Color(0xFFEF4444)),
                          label: const Text(
                            'Reset',
                            style: TextStyle(
                              color: Color(0xFFEF4444),
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Badge indikator kesiapan pangkat 2
                    Container(
                      margin: const EdgeInsets.only(top: 4, bottom: 12),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 8),
                      decoration: BoxDecoration(
                        color: isReady
                            ? const Color(0xFFECFDF5)
                            : const Color(0xFFFEF3C7),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isReady
                                ? Icons.check_circle_rounded
                                : Icons.info_rounded,
                            size: 16,
                            color: isReady
                                ? const Color(0xFF059669)
                                : const Color(0xFFD97706),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              isReady
                                  ? 'Jumlah pangkat 2 terpenuhi! Siap diurutkan dengan Bitonic Sort.'
                                  : 'Tambah $needed pesanan lagi agar genap pangkat 2 (2, 4, 8, 16).',
                              style: TextStyle(
                                color: isReady
                                    ? const Color(0xFF065F46)
                                    : const Color(0xFF92400E),
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    if (_queueList.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Text(
                          'Belum ada antrian. Klik salah satu layanan di atas untuk memesan.',
                          style:
                          TextStyle(color: Color(0xFF64748B), fontSize: 12),
                        ),
                      )
                    else
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _queueList.map((num) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 7),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0F9FF),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: const Color(0xFFBAE6FD),
                              ),
                            ),
                            child: Text(
                              '#$num',
                              style: const TextStyle(
                                color: Color(0xFF0284C7),
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                              ),
                            ),
                          );
                        }).toList(),
                      ),

                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: _openBitonicPage,
                        icon: const Icon(Icons.auto_graph_rounded),
                        label: const Text(
                          'Urutkan Prioritas (Bitonic Sort)',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isReady
                              ? const Color(0xFF10B981)
                              : const Color(0xFF0284C7),
                          foregroundColor: Colors.white,
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// HALAMAN 2: DETAIL PEMESANAN (TERBUKA SAAT SALAH SATU DARI 10 KOTAK DIKLIK)
// ============================================================================
class ServiceOrderDetailPage extends StatefulWidget {
  final ServiceItem service;

  const ServiceOrderDetailPage({super.key, required this.service});

  @override
  State<ServiceOrderDetailPage> createState() => _ServiceOrderDetailPageState();
}

class _ServiceOrderDetailPageState extends State<ServiceOrderDetailPage> {
  final TextEditingController _nameController =
  TextEditingController(text: 'Pelanggan Baru');
  final TextEditingController _detailController = TextEditingController();
  late String _selectedOption;
  late int _previewQueueNumber;

  @override
  void initState() {
    super.initState();
    _selectedOption = widget.service.options.first;
    _previewQueueNumber = Random().nextInt(89) + 10;
  }

  void _confirmOrder() {
    Navigator.pop(context, _previewQueueNumber);
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.service;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F7FB),
        foregroundColor: const Color(0xFF0F172A),
        elevation: 0,
        title: Text(
          'Order ${s.title}',
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Layanan Terpilih
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [s.color, s.secondaryColor],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: s.color.withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(s.icon, color: Colors.white, size: 34),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            s.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            s.subtitle,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.9),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Form Input Pemesanan
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0F172A).withValues(alpha: 0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Pilih Paket / Layanan',
                      style: TextStyle(
                        color: Color(0xFF0F172A),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: s.options.map((opt) {
                        final isSelected = _selectedOption == opt;
                        return ChoiceChip(
                          label: Text(opt),
                          selected: isSelected,
                          selectedColor: s.color,
                          backgroundColor: const Color(0xFFF1F5F9),
                          labelStyle: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF334155),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                          onSelected: (_) =>
                              setState(() => _selectedOption = opt),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Nama Pemesan',
                      style: TextStyle(
                        color: Color(0xFF0F172A),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _nameController,
                      style: const TextStyle(color: Color(0xFF0F172A)),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFFF8FAFC),
                        prefixIcon: Icon(Icons.person_outline, color: s.color),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                          const BorderSide(color: Color(0xFFE2E8F0)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                          const BorderSide(color: Color(0xFFE2E8F0)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      s.inputLabel,
                      style: const TextStyle(
                        color: Color(0xFF0F172A),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _detailController,
                      style: const TextStyle(color: Color(0xFF0F172A)),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFFF8FAFC),
                        prefixIcon:
                        Icon(Icons.edit_note_rounded, color: s.color),
                        hintText: s.inputHint,
                        hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                          const BorderSide(color: Color(0xFFE2E8F0)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                          const BorderSide(color: Color(0xFFE2E8F0)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: s.color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: s.color.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Nomor Antrian Anda:',
                            style: TextStyle(
                              color: Color(0xFF334155),
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            '#$_previewQueueNumber',
                            style: TextStyle(
                              color: s.secondaryColor,
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: _confirmOrder,
                        icon: const Icon(Icons.check_circle_rounded),
                        label: const Text(
                          'Pesan & Masukkan ke Antrian',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: s.color,
                          foregroundColor: Colors.white,
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// HALAMAN 3: VISUALISASI BITONIC SORT UNTUK PRIORITAS NOMOR ANTRIAN
// ============================================================================
class BitonicHomePage extends StatefulWidget {
  final List<int> initialQueues;

  const BitonicHomePage({super.key, required this.initialQueues});

  @override
  State<BitonicHomePage> createState() => _BitonicHomePageState();
}

class _BitonicHomePageState extends State<BitonicHomePage> {
  late final TextEditingController _controller;

  String _statusText = 'Tekan tombol untuk mengurutkan prioritas antrian';
  Color _statusColor = const Color(0xFF64748B);

  List<int>? _initialArray;
  List<int>? _ascendingArray;
  List<int>? _descendingArray;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.initialQueues.isNotEmpty
          ? widget.initialQueues.join(', ')
          : '47, 12, 89, 25, 63, 18, 74, 31',
    );
  }

  bool _isPowerOfTwo(int n) => n > 0 && (n & (n - 1)) == 0;

  void _compAndSwap(List<int> a, int i, int j, int dir) {
    if ((dir == 1 && a[i] > a[j]) || (dir == 0 && a[i] < a[j])) {
      int temp = a[i];
      a[i] = a[j];
      a[j] = temp;
    }
  }

  void _bitonicMerge(List<int> a, int low, int cnt, int dir) {
    if (cnt > 1) {
      int k = cnt ~/ 2;
      for (int i = low; i < low + k; i++) {
        _compAndSwap(a, i, i + k, dir);
      }
      _bitonicMerge(a, low, k, dir);
      _bitonicMerge(a, low + k, k, dir);
    }
  }

  void _bitonicSort(List<int> a, int low, int cnt, int dir) {
    if (cnt > 1) {
      int k = cnt ~/ 2;
      _bitonicSort(a, low, k, 1);
      _bitonicSort(a, low + k, k, 0);
      _bitonicMerge(a, low, cnt, dir);
    }
  }

  void _runSort() {
    final raw = _controller.text.trim();
    if (raw.isEmpty) return;

    try {
      final parsed = raw
          .split(',')
          .where((e) => e.trim().isNotEmpty)
          .map((e) => int.parse(e.trim()))
          .toList();

      if (!_isPowerOfTwo(parsed.length)) {
        setState(() {
          _statusColor = const Color(0xFFDC2626);
          _statusText =
          'Jumlah antrian (${parsed.length}) tidak valid. Wajib 2, 4, 8, atau 16 nomor.';
          _initialArray = null;
        });
        return;
      }

      final asc = List<int>.from(parsed);
      _bitonicSort(asc, 0, asc.length, 1);

      final desc = List<int>.from(parsed);
      _bitonicSort(desc, 0, desc.length, 0);

      setState(() {
        _statusColor = const Color(0xFF059669);
        _statusText = 'Bitonic Sort Selesai (${parsed.length} Antrian Diproses)';
        _initialArray = parsed;
        _ascendingArray = asc;
        _descendingArray = desc;
      });
    } catch (_) {
      setState(() {
        _statusColor = const Color(0xFFDC2626);
        _statusText = 'Format salah! Pisahkan nomor antrian dengan koma.';
      });
    }
  }

  void _generateRandom() {
    final rand = Random();
    final list = List.generate(8, (_) => rand.nextInt(89) + 10);
    setState(() {
      _controller.text = list.join(', ');
      _initialArray = null;
      _statusColor = const Color(0xFF0284C7);
      _statusText = '8 nomor antrian acak siap diurutkan.';
    });
  }

  void _reset() {
    setState(() {
      _controller.clear();
      _initialArray = null;
      _statusColor = const Color(0xFF64748B);
      _statusText = 'Tekan tombol untuk melihat hasil Bitonic Sort';
    });
  }

  Widget _buildStageRow(
      String title, List<int> numbers, Color boxColor, Color textColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 14, bottom: 8),
          child: Text(
            title,
            style: const TextStyle(
              color: Color(0xFF1E293B),
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Row(
          children: numbers.map((num) {
            return Expanded(
              child: Container(
                height: 46,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  color: boxColor,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: boxColor.withValues(alpha: 0.25),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  '#$num',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F7FB),
        foregroundColor: const Color(0xFF0284C7),
        elevation: 0,
        title: const Text(
          'Kembali ke Layanan',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'BITONIC SORT ANTRIAN',
                style: TextStyle(
                  color: Color(0xFF0284C7),
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.1,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Pengurutan Prioritas Nomor Antrian (2ⁿ Elemen)',
                style: TextStyle(color: Color(0xFF64748B), fontSize: 13),
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0F172A).withValues(alpha: 0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Nomor Antrian Teracak',
                      style: TextStyle(
                        color: Color(0xFF0F172A),
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Jumlah wajib pangkat 2 (contoh: 4 atau 8 nomor antrian)',
                      style: TextStyle(color: Color(0xFF64748B), fontSize: 12),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _controller,
                      style: const TextStyle(
                        color: Color(0xFF0F172A),
                        fontWeight: FontWeight.w600,
                      ),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFFF8FAFC),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                          const BorderSide(color: Color(0xFFE2E8F0)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                          const BorderSide(color: Color(0xFFE2E8F0)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: _runSort,
                        icon: const Icon(Icons.bolt_rounded),
                        label: const Text(
                          'Jalankan Bitonic Sort',
                          style: TextStyle(
                              fontSize: 15, fontWeight: FontWeight.bold),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0284C7),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _generateRandom,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFE0F2FE),
                              foregroundColor: const Color(0xFF0284C7),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Acak 8 Antrian',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _reset,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFF1F5F9),
                              foregroundColor: const Color(0xFF64748B),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Hapus',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0F172A).withValues(alpha: 0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _statusText,
                      style: TextStyle(
                        color: _statusColor,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (_initialArray != null) ...[
                      _buildStageRow(
                        '1. Antrian Masuk Awal (Acak)',
                        _initialArray!,
                        const Color(0xFF64748B),
                        Colors.white,
                      ),
                      _buildStageRow(
                        '2. Prioritas Utama (Kecil ke Besar ▲)',
                        _ascendingArray!,
                        const Color(0xFF10B981),
                        Colors.white,
                      ),
                      _buildStageRow(
                        '3. Urutan Terakhir (Besar ke Kecil ▼)',
                        _descendingArray!,
                        const Color(0xFF0284C7),
                        Colors.white,
                      ),
                    ]
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}