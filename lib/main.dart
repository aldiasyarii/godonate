import 'package:flutter/material.dart';

void main() => runApp(const GoDonateApp());

class GoDonateApp extends StatelessWidget {
  const GoDonateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'godonate',
      theme: ThemeData(useMaterial3: true),
      home: const GoDonateHome(),
    );
  }
}

class GoDonateHome extends StatelessWidget {
  const GoDonateHome({super.key});

  @override
  Widget build(BuildContext context) {
    final menus = <_MenuItem>[
      _MenuItem(' Kampanye Populer', const CampaignStackPage()),
      _MenuItem(' Ringkasan Donasi', const DonationPaddingPage()),
      _MenuItem(' Tentang & Kontak', const AboutAlignPage()),
      _MenuItem(' Metode Pembayaran', const PaymentButtonPage()),
      _MenuItem(' Form Donasi', const DonateFormTextFieldPage()),
      _MenuItem(' Galeri Kampanye', const CampaignImagePage()),
      _MenuItem(' Kategori Donasi', const CategoryContainerPage()),
      _MenuItem(' Layanan', const CategoryIconPage()),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('godonate'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _HeaderCard(),
          const SizedBox(height: 14),
          const Text(
            'Menu',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...menus.map(
                (m) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => m.page),
                ),
                child: Text(m.title),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
        children: const [
          Icon(Icons.volunteer_activism, size: 34),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Bantu sesama lewat kampanye donasi.\nPilih kampanye, isi donasi, lalu bayar.',
              style: TextStyle(height: 1.3),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuItem {
  final String title;
  final Widget page;
  _MenuItem(this.title, this.page);
}

// =====================================================
// 1) STACK — Kampanye populer (kartu bergambar + overlay)
// =====================================================
class CampaignStackPage extends StatelessWidget {
  const CampaignStackPage({super.key});

  @override
  Widget build(BuildContext context) {
    final campaigns = [
      _Campaign(
        title: 'Bantu Korban Banjir',
        org: 'Relawan Nusantara',
        target: 50000000,
        collected: 18500000,
        imageUrl:
        'https://images.unsplash.com/photo-1547683905-f686c993aae5?auto=format&fit=crop&w=1200&q=60',
      ),
      _Campaign(
        title: 'Donasi Kesehatan Anak',
        org: 'Sehat Bersama',
        target: 80000000,
        collected: 42000000,
        imageUrl:
        'https://images.unsplash.com/photo-1584515933487-779824d29309?auto=format&fit=crop&w=1200&q=60',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Kampanye Populer')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: campaigns.length,
        separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (context, i) => _CampaignStackCard(campaign: campaigns[i]),
      ),
    );
  }
}

class _CampaignStackCard extends StatelessWidget {
  final _Campaign campaign;
  const _CampaignStackCard({required this.campaign});

  @override
  Widget build(BuildContext context) {
    final progress = (campaign.collected / campaign.target).clamp(0.0, 1.0);

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        height: 220,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(campaign.imageUrl, fit: BoxFit.cover),
            Container(color: Colors.black.withOpacity(0.35)),
            Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.45),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      campaign.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      campaign.org,
                      style: const TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(value: progress),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Terkumpul: Rp ${_fmt(campaign.collected)} dari Rp ${_fmt(campaign.target)}',
                      style: const TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CampaignDetailPage(campaign: campaign),
                            ),
                          );
                        },
                        icon: const Icon(Icons.favorite),
                        label: const Text('Lihat Detail'),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CampaignDetailPage extends StatelessWidget {
  final _Campaign campaign;
  const CampaignDetailPage({super.key, required this.campaign});

  @override
  Widget build(BuildContext context) {
    final progress = (campaign.collected / campaign.target).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Kampanye')),
      body: ListView(
        children: [
          // Header gambar
          SizedBox(
            height: 240,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(campaign.imageUrl, fit: BoxFit.cover),
                Container(color: Colors.black.withOpacity(0.35)),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: Text(
                    campaign.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  campaign.org,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),

                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(value: progress),
                ),
                const SizedBox(height: 8),
                Text(
                  'Terkumpul: Rp ${_fmt(campaign.collected)} dari Rp ${_fmt(campaign.target)}',
                ),
                const SizedBox(height: 16),

                const Text(
                  'Deskripsi',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Kampanye ini bertujuan membantu kebutuhan darurat dan pemulihan '
                      'bagi penerima manfaat. Donasi kamu akan digunakan untuk logistik, '
                      'kebutuhan pokok, dan dukungan lapangan.',
                  style: TextStyle(height: 1.35),
                ),

                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.black12),
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.verified, size: 28),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Kampanye terverifikasi. Laporan penyaluran akan diperbarui berkala.',
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DonateFormTextFieldPage(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.favorite),
                    label: const Text('Donasi Sekarang'),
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
// =====================================================
// 2) PADDING — Ringkasan donasi
// =====================================================
class DonationPaddingPage extends StatelessWidget {
  const DonationPaddingPage({super.key});

  @override
  Widget build(BuildContext context) {
    // contoh data ringkasan (dummy) biar terasa nyata
    const campaignName = 'Bantu Korban Banjir';
    const donatorName = "Aldi Mas'udan Asy'ari";
    const donation = 50000;
    const fee = 2500; // biaya layanan opsional
    const total = donation + fee;

    return Scaffold(
      appBar: AppBar(title: const Text('Ringkasan Donasi (Padding)')),
      body: ListView(
        padding: const EdgeInsets.all(16), // padding halaman
        children: [
          const Text(
            'Ringkasan Pembayaran',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          // Kartu ringkasan utama
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16), // padding isi kartu
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Detail Donasi',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),

                  _row('Kampanye', campaignName),
                  const SizedBox(height: 6),
                  _row('Donatur', donatorName),
                  const SizedBox(height: 6),
                  _row('Nominal', 'Rp ${_fmt(donation)}'),
                  const SizedBox(height: 6),
                  _row('Biaya layanan', 'Rp ${_fmt(fee)}'),
                  const Divider(height: 22),
                  _row(
                    'Total Bayar',
                    'Rp ${_fmt(total)}',
                    isBold: true,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 14),

          // Info kecil: contoh padding beda-beda
          Container(
            color: Colors.blue.withOpacity(0.10),
            child: const Padding(
              padding: EdgeInsets.fromLTRB(20, 10, 14, 14),
              child: Text(
                'Tips: Donasi kamu akan diproses setelah pembayaran berhasil.\n'
                    ,
                style: TextStyle(height: 1.3),
              ),
            ),
          ),
          const SizedBox(height: 14),

          Container(
            color: Colors.green.withOpacity(0.10),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              child: Text(
                'Kamu bisa cek riwayat donasi di menu profil .\n'
                   ,
                style: TextStyle(height: 1.3),
              ),
            ),
          ),

          const SizedBox(height: 18),

          // Tombol lanjut bayar (ElevatedButton tetap boleh ada)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30), // padding tombol
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Simulasi: lanjut ke pembayaran...')),
                );
              },
              icon: const Icon(Icons.lock),
              label: const Text('Bayar Sekarang'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String left, String right, {bool isBold = false}) {
    final style = TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 120, child: Text(left, style: style)),
        Expanded(child: Text(right, style: style)),
      ],
    );
  }
}
// =====================================================
// 3) ALIGN — Tentang & kontak
// =====================================================
class AboutAlignPage extends StatelessWidget {
  const AboutAlignPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang & Kontak (Align)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.black12),
          ),
          child: Stack(
            children: [
              const Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'godonate',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    '\n'
                        '',
                    textAlign: TextAlign.center,
                    style: TextStyle(height: 1.3),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Kontak: support@godonate.id')),
                      );
                    },
                    icon: const Icon(Icons.support_agent),
                    label: const Text('Hubungi Support'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =====================================================
// 4) ELEVATED BUTTON — Metode pembayaran
// =====================================================

class PaymentButtonPage extends StatefulWidget {
  const PaymentButtonPage({super.key});

  @override
  State<PaymentButtonPage> createState() => _PaymentButtonPageState();
}

class _PaymentButtonPageState extends State<PaymentButtonPage> {
  String? selected; // null berarti belum pilih

  void pick(String method) {
    setState(() => selected = method);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Metode dipilih: $method')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Metode Pembayaran')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Pilih Metode Pembayaran',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(
                  selected == null ? 'Belum dipilih' : 'Terpilih: $selected',
                  style: const TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          ElevatedButton.icon(
            onPressed: () => pick('Transfer Bank (Virtual Account)'),
            icon: const Icon(Icons.account_balance),
            label: const Text('Transfer Bank (VA)'),
          ),
          const SizedBox(height: 10),

          ElevatedButton.icon(
            onPressed: () => pick('E-Wallet (OVO/DANA/GoPay)'),
            icon: const Icon(Icons.account_balance_wallet),
            label: const Text('E-Wallet'),
          ),
          const SizedBox(height: 10),

          ElevatedButton.icon(
            onPressed: () => pick('Kartu Kredit/Debit'),
            icon: const Icon(Icons.credit_card),
            label: const Text('Kartu Kredit/Debit'),
          ),

          const SizedBox(height: 18),

          // Tombol lanjut hanya aktif jika sudah pilih metode
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: selected == null
                  ? null
                  : () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PaymentStatusPage(method: selected!),
                  ),
                );
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 14),
                child: Text('Lanjut Bayar'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PaymentStatusPage extends StatelessWidget {
  final String method;
  const PaymentStatusPage({super.key, required this.method});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Status Pembayaran')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.black12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.hourglass_top, size: 46),
              const SizedBox(height: 12),
              const Text(
                'Menunggu Pembayaran',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                'Metode: $method',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 14),
              const Text(
                'Ini simulasi. Pada aplikasi nyata, di sini biasanya ada instruksi pembayaran '
                    'atau nomor Virtual Account/QR.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54, height: 1.3),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text(' Pembayaran berhasil ✅')),
                  );
                },
                icon: const Icon(Icons.check_circle),
                label: const Text(' Berhasil'),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () => Navigator.popUntil(context, (r) => r.isFirst),
                child: const Text('Kembali ke Beranda'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// =====================================================
// 5) TEXT FIELD — Form donasi
// =====================================================
class DonateFormTextFieldPage extends StatefulWidget {
  const DonateFormTextFieldPage({super.key});

  @override
  State<DonateFormTextFieldPage> createState() => _DonateFormTextFieldPageState();
}

class _DonateFormTextFieldPageState extends State<DonateFormTextFieldPage> {
  final nameC = TextEditingController();
  final amountC = TextEditingController();
  final noteC = TextEditingController();

  final quickAmounts = const [10000, 25000, 50000, 100000];

  @override
  void dispose() {
    nameC.dispose();
    amountC.dispose();
    noteC.dispose();
    super.dispose();
  }

  void setQuickAmount(int value) {
    amountC.text = value.toString();
    FocusScope.of(context).unfocus();
    setState(() {});
  }

  void submit() {
    final name = nameC.text.trim();
    final amountText = amountC.text.trim();

    final amount = int.tryParse(amountText);
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama donatur wajib diisi.')),
      );
      return;
    }
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nominal harus angka dan > 0.')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Data tersimpan ✅ Donasi Rp ${_fmt(amount)}')),
    );

    // Lanjut ke ringkasan (dummy). Kalau mau lebih nyata, nanti kita kirim data.
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const DonationPaddingPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Donasi')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Isi Data Donasi',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black12),
            ),
            child: const Text(
              'Lengkapi form berikut untuk melanjutkan donasi.\n'
                  'Nominal bisa dipilih cepat atau diketik manual.',
              style: TextStyle(height: 1.3),
            ),
          ),

          const SizedBox(height: 14),

          TextField(
            controller: nameC,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Nama Donatur',
              hintText: 'Contoh: Aldi',
            ),
          ),
          const SizedBox(height: 12),

          TextField(
            controller: amountC,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Nominal Donasi',
              hintText: 'Contoh: 50000',
              prefixText: 'Rp ',
            ),
            onChanged: (_) => setState(() {}),
          ),

          const SizedBox(height: 10),
          const Text(
            'Pilih cepat:',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: quickAmounts.map((v) {
              final selected = amountC.text.trim() == v.toString();
              return ElevatedButton(
                onPressed: () => setQuickAmount(v),
                child: Text(selected ? '✓ Rp ${_fmt(v)}' : 'Rp ${_fmt(v)}'),
              );
            }).toList(),
          ),

          const SizedBox(height: 14),

          TextField(
            controller: noteC,
            maxLines: 3,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Pesan (opsional)',
              hintText: 'Semoga bermanfaat...',
            ),
          ),

          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: submit,
              icon: const Icon(Icons.arrow_forward),
              label: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text('Lanjut ke Ringkasan'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// 6) IMAGE — Galeri kampanye
// =====================================================
class CampaignImagePage extends StatelessWidget {
  const CampaignImagePage({super.key});

  @override
  Widget build(BuildContext context) {
    final campaigns = [
      (
      'Bantu Korban Banjir',
      'https://images.unsplash.com/photo-1547683905-f686c993aae5?auto=format&fit=crop&w=1200&q=60',
      ),
      (
      'Donasi Kesehatan Anak',
      'https://images.unsplash.com/photo-1584515933487-779824d29309?auto=format&fit=crop&w=1200&q=60',
      ),
      (
      'Pendidikan untuk Semua',
      'https://images.unsplash.com/photo-1520975958225-1b1b23f1f4b8?auto=format&fit=crop&w=1200&q=60',
      ),
      (
      'Paket Sembako',
      'https://images.unsplash.com/photo-1604909053196-969c3e9d7c04?auto=format&fit=crop&w=1200&q=60',
      ),
      (
      'Bantu Panti Asuhan',
      'https://images.unsplash.com/photo-1607619056574-7b8d3ee536b2?auto=format&fit=crop&w=1200&q=60',
      ),
      (
      'Tanggap Bencana',
      'https://images.unsplash.com/photo-1509099836639-18ba1795216d?auto=format&fit=crop&w=1200&q=60',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Galeri Kampanye')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: campaigns.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.82,
          ),
          itemBuilder: (context, i) {
            final title = campaigns[i].$1;
            final url = campaigns[i].$2;

            return InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CampaignImageDetailPage(title: title, imageUrl: url),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.black12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                      child: Image.network(
                        url,
                        height: 140,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        'Lihat detail',
                        style: TextStyle(color: Colors.black54),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class CampaignImageDetailPage extends StatelessWidget {
  final String title;
  final String imageUrl;

  const CampaignImageDetailPage({
    super.key,
    required this.title,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Gambar')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              imageUrl,
              height: 260,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Ini adalah galeri kampanye pada aplikasi donasi. '
                'Biasanya berisi foto kegiatan/penyaluran atau kondisi penerima bantuan.',
            style: TextStyle(height: 1.3, color: Colors.black87),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Simulasi: dibagikan ✅')),
              );
            },
            icon: const Icon(Icons.share),
            label: const Text('Bagikan'),
          ),
        ],
      ),
    );
  }
}
// =====================================================
// 7) CONTAINER — Kategori donasi
// =====================================================
class CategoryContainerPage extends StatelessWidget {
  const CategoryContainerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = const [
      ('Bencana', Icons.flood, 'Donasi untuk respon bencana dan pemulihan.'),
      ('Kesehatan', Icons.health_and_safety, 'Bantu biaya pengobatan & alat kesehatan.'),
      ('Pendidikan', Icons.school, 'Dukung sekolah, beasiswa, dan perlengkapan belajar.'),
      ('Sosial', Icons.people, 'Bantu kebutuhan pokok & kegiatan sosial.'),
      ('Lingkungan', Icons.park, 'Aksi tanam pohon, bersih sungai, dan lainnya.'),
      ('Rumah Ibadah', Icons.mosque, 'Renovasi & perawatan rumah ibadah.'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Kategori Donasi')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.05,
        ),
        itemBuilder: (context, i) {
          final name = categories[i].$1;
          final icon = categories[i].$2;
          final desc = categories[i].$3;

          return InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CategoryCampaignListPage(categoryName: name),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.black12),
                color: Colors.black.withOpacity(0.03),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                      border: Border.all(color: Colors.black12),
                    ),
                    child: Icon(icon, size: 26),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    desc,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.black54, height: 1.2),
                  ),
                  const Spacer(),
                  Row(
                    children: const [
                      Text('Lihat kampanye', style: TextStyle(color: Colors.black54)),
                      Spacer(),
                      Icon(Icons.chevron_right, color: Colors.black54),
                    ],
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

class CategoryCampaignListPage extends StatelessWidget {
  final String categoryName;
  const CategoryCampaignListPage({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    // Dummy kampanye per kategori (wajar untuk tugas)
    final campaigns = [
      'Bantu cepat: $categoryName',
      'Donasi rutin: $categoryName',
      'Program khusus: $categoryName',
    ];

    return Scaffold(
      appBar: AppBar(title: Text('Kampanye: $categoryName')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: campaigns.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          return Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black12),
            ),
            child: Row(
              children: [
                const Icon(Icons.volunteer_activism),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    campaigns[i],
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Simulasi: buka detail "${campaigns[i]}"')),
                    );
                  },
                  child: const Text('Detail'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
// =====================================================
// 8) ICON — Ikon kategori
// =====================================================
class CategoryIconPage extends StatelessWidget {
  const CategoryIconPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = const [
      ('Donasi Cepat', Icons.flash_on, 'Pilih nominal cepat dan donasi sekali klik.'),
      ('Kampanye Terbaru', Icons.new_releases, 'Lihat kampanye yang baru dibuka.'),
      ('Riwayat Donasi', Icons.receipt_long, 'Cek daftar transaksi donasi kamu.'),
      ('Pengingat Donasi', Icons.notifications_active, 'Atur pengingat donasi rutin.'),
      ('Profil', Icons.person, 'Kelola data akun dan preferensi.'),
      ('Bantuan', Icons.support_agent, 'Hubungi layanan pelanggan.'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Layanan')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final title = items[i].$1;
          final icon = items[i].$2;
          final subtitle = items[i].$3;

          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black12),
            ),
            child: ListTile(
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.black.withOpacity(0.04),
                  border: Border.all(color: Colors.black12),
                ),
                child: Icon(icon),
              ),
              title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Fitur "$title" dipilih')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// ====== MODEL & HELPER ======
class _Campaign {
  final String title;
  final String org;
  final int target;
  final int collected;
  final String imageUrl;

  _Campaign({
    required this.title,
    required this.org,
    required this.target,
    required this.collected,
    required this.imageUrl,
  });
}

String _fmt(int n) {
  final s = n.toString();
  final buf = StringBuffer();
  for (int i = 0; i < s.length; i++) {
    final idxFromEnd = s.length - i;
    buf.write(s[i]);
    if (idxFromEnd > 1 && idxFromEnd % 3 == 1) buf.write('.');
  }
  return buf.toString();
}