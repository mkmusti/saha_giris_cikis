// lib/screens/ayarlar_sayfasi.dart

import 'dart:ui';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:csv/csv.dart';
import 'package:share_plus/share_plus.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';
import 'dart:convert';

import '../models/arac_model.dart';
import '../services/database_service.dart';
import '../services/tema_servisi.dart';
import '../services/bildirim_servisi.dart';
import '../utils/plate_validator.dart';
import '../widgets/glass_container.dart';

import 'help_page.dart';
import 'about_page.dart';
import 'feedback_page.dart';
import 'arac_gecmis_sayfasi.dart';

class AyarlarSayfasi extends StatefulWidget {
  const AyarlarSayfasi({super.key});

  @override
  State<AyarlarSayfasi> createState() => _AyarlarSayfasiState();
}

class _AyarlarSayfasiState extends State<AyarlarSayfasi>
    with SingleTickerProviderStateMixin {
  final DatabaseService _dbService = DatabaseService();
  final TextEditingController _plakaController = TextEditingController();
  final TextEditingController _surucuController = TextEditingController();
  final TextEditingController _baslangicKmController = TextEditingController();

  List<OzelPlaka> _ozelPlakalar = [];
  late TabController _tabController;

  int _toplamGirisCikis = 0;
  int _icerdekiAracSayisi = 0;
  double _toplamKatEdilenKm = 0.0;
  List<Map<String, dynamic>> _enCokGelenFirmalar = [];
  List<Map<String, dynamic>> _enCokGirisYapanSuruculer = [];
  List<Map<String, dynamic>> _ozelAracKmRaporu = [];
  bool _raporYukleniyor = false;

  // Bildirim ayarları
  bool _gunlukOzetAktif = false;
  int _gunlukOzetSaati = 18;
  int _uzunSureEsigi = 4; // saat

  InterstitialAd? _gecisReklami;
  final String _gecisReklamUnitId = 'ca-app-pub-6890807918605748/INTERSTITIAL_UNIT_ID';

  @override
  void initState() {
    super.initState();
    _ozelPlakalariYukle();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_handleTabSelection);
    _raporlariYukle();
    _gecisReklaminiYukle();
  }

  void _gecisReklaminiYukle() {
    InterstitialAd.load(
      adUnitId: _gecisReklamUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _gecisReklami = ad;
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) { ad.dispose(); _gecisReklaminiYukle(); },
            onAdFailedToShowFullScreenContent: (ad, err) { ad.dispose(); _gecisReklaminiYukle(); },
          );
        },
        onAdFailedToLoad: (error) => debugPrint('Geçiş reklamı yüklenemedi: $error'),
      ),
    );
  }

  void _gecisReklaminiGoster() {
    _gecisReklami?.show();
  }

  void _handleTabSelection() {
    if (_tabController.indexIsChanging ||
        _tabController.index != _tabController.previousIndex) {
      if (_tabController.index == 1 || _tabController.index == 2) _raporlariYukle();
    }
  }

  Future<void> _raporlariYukle() async {
    if (mounted) setState(() => _raporYukleniyor = true);
    final loglar = await _dbService.tumGirisLoglariGetir();

    _toplamGirisCikis = loglar.length;
    _icerdekiAracSayisi = loglar.where((l) => l.icerideMi).length;

    final firmaSayilari = <String, int>{};
    for (var log in loglar) {
      if (log.firma.isNotEmpty) firmaSayilari[log.firma] = (firmaSayilari[log.firma] ?? 0) + 1;
    }
    _enCokGelenFirmalar = firmaSayilari.entries
        .map((e) => {'isim': e.key, 'adet': e.value})
        .toList()
      ..sort((a, b) => (b['adet'] as int).compareTo(a['adet'] as int));

    final surucuSayilari = <String, int>{};
    for (var log in loglar) {
      if (log.sebep.isNotEmpty) surucuSayilari[log.sebep] = (surucuSayilari[log.sebep] ?? 0) + 1;
    }
    _enCokGirisYapanSuruculer = surucuSayilari.entries
        .map((e) => {'isim': e.key, 'adet': e.value})
        .toList()
      ..sort((a, b) => (b['adet'] as int).compareTo(a['adet'] as int));

    _toplamKatEdilenKm = 0.0;
    final Map<String, List<GirisLog>> aracLogGruplari = {};
    for (var log in loglar.where((l) => l.ozelAracGorevi)) {
      aracLogGruplari.putIfAbsent(log.plaka, () => []).add(log);
    }
    _ozelAracKmRaporu = [];
    for (var plaka in aracLogGruplari.keys) {
      double aracToplamKm = 0.0;
      int gorevSayisi = 0;
      for (var log in aracLogGruplari[plaka]!) {
        if (log.girisKm != null && log.cikisKm != null) {
          aracToplamKm += (log.cikisKm! - log.girisKm!).abs();
          gorevSayisi++;
        }
      }
      _toplamKatEdilenKm += aracToplamKm;
      _ozelAracKmRaporu.add({'plaka': plaka, 'toplam_km': aracToplamKm, 'gorev_sayisi': gorevSayisi});
    }
    _ozelAracKmRaporu.sort((a, b) => (b['toplam_km'] as double).compareTo(a['toplam_km'] as double));

    if (mounted) setState(() => _raporYukleniyor = false);
  }

  Future<void> _ozelPlakalariYukle() async {
    final plakalar = await _dbService.tumOzelPlakalariGetir();
    if (mounted) setState(() => _ozelPlakalar = plakalar);
  }

  Future<void> _ozelPlakaEkle() async {
    if (_plakaController.text.isEmpty || _surucuController.text.isEmpty ||
        _baslangicKmController.text.isEmpty) {
      _showSnackBar("Tüm alanları doldurun.", Colors.orange);
      return;
    }
    String plaka = _plakaController.text.trim().toUpperCase().replaceAll(' ', '');
    if (!PlateValidator.isValidTurkishPlate(plaka)) {
      _showSnackBar("Geçersiz plaka formatı.", Colors.red);
      return;
    }
    await _dbService.ozelPlakaEkle(
      plaka: plaka,
      baslangicKm: int.parse(_baslangicKmController.text),
      surucu: _surucuController.text,
    );
    _plakaController.clear();
    _surucuController.clear();
    _baslangicKmController.clear();
    _ozelPlakalariYukle();
    _showSnackBar("Özel araç eklendi.", Colors.green);
  }

  Future<void> _ozelPlakaSil(OzelPlaka plaka) async {
    bool? onay = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E2A3A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Aracı Sil", style: TextStyle(color: Colors.white)),
        content: Text("${plaka.plaka} aracını listeden silmek istiyor musunuz?",
            style: const TextStyle(color: Colors.white70)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text("İptal")),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Sil", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
    if (onay != true) return;
    await _dbService.ozelPlakaSil(plaka.plaka);
    _ozelPlakalariYukle();
    _showSnackBar("${plaka.plaka} silindi.", Colors.red);
  }

  // ─── CSV Dışa Aktarma ─────────────────────────────────────────────

  Future<void> _verileriCsvDisaAktar() async {
    try {
      final loglar = await _dbService.tumGirisLoglariGetir();
      if (loglar.isEmpty) { _showSnackBar("Dışa aktarılacak kayıt yok.", Colors.orange); return; }

      List<List<dynamic>> rows = [
        ["ID", "Plaka", "Firma/Gidilen Yer", "Sebep/Sürücü",
          "Giriş Zamanı", "Çıkış Zamanı", "Giriş KM", "Çıkış KM",
          "Özel Araç", "İçeride Mi"]
      ];
      for (var log in loglar) {
        rows.add([
          log.id, log.plaka, log.firma, log.sebep,
          DateFormat('yyyy-MM-dd HH:mm:ss').format(log.girisZamani),
          log.cikisZamani != null ? DateFormat('yyyy-MM-dd HH:mm:ss').format(log.cikisZamani!) : "Açık",
          log.girisKm ?? "", log.cikisKm ?? "",
          log.ozelAracGorevi ? "Evet" : "Hayır",
          log.icerideMi ? "Evet" : "Hayır",
        ]);
      }

      String csvData = ListToCsvConverter(
          fieldDelimiter: ',', textDelimiter: '"', eol: '\r\n').convert(rows);
      final bom = utf8.encode('\uFEFF');
      final csvBytes = utf8.encode(csvData);
      final fullBytes = [...bom, ...csvBytes];

      final Directory dir = Platform.isAndroid
          ? (Directory('/storage/emulated/0/Download')..createSync(recursive: true))
          : await getApplicationDocumentsDirectory();

      final String fileName =
          "saha_loglari_${DateFormat('yyyyMMdd_HHmmss').format(DateTime.now())}.csv";
      final file = File('${dir.path}/$fileName');
      await file.writeAsBytes(fullBytes);

      _showSnackBar("CSV kaydedildi: ${file.path}", Colors.green);
      _gecisReklaminiGoster();
      await SharePlus.instance.share(
        ShareParams(files: [XFile(file.path)], text: 'Saha Operasyon Log Kayıtları'),
      );
    } catch (e) {
      _showSnackBar("Dışa aktarma hatası: $e", Colors.red);
    }
  }

  // ─── PDF Dışa Aktarma ─────────────────────────────────────────────

  Future<void> _verileriPdfDisaAktar() async {
    try {
      final loglar = await _dbService.tumGirisLoglariGetir();
      if (loglar.isEmpty) { _showSnackBar("PDF için kayıt yok.", Colors.orange); return; }

      final pdf = pw.Document();
      final font = await PdfGoogleFonts.notoSansRegular();
      final fontBold = await PdfGoogleFonts.notoSansBold();

      // Sayfaları 30'ar log ile böl
      const int sayfaBasinaKayit = 30;
      final int sayfaSayisi = (loglar.length / sayfaBasinaKayit).ceil();

      for (int sayfa = 0; sayfa < sayfaSayisi; sayfa++) {
        final baslangic = sayfa * sayfaBasinaKayit;
        final bitis = (baslangic + sayfaBasinaKayit).clamp(0, loglar.length);
        final sayfaLoglar = loglar.sublist(baslangic, bitis);

        pdf.addPage(
          pw.Page(
            pageFormat: PdfPageFormat.a4.landscape,
            margin: const pw.EdgeInsets.all(24),
            build: (pw.Context context) {
              return pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        'Saha Operasyon Takip — Giriş/Çıkış Raporu',
                        style: pw.TextStyle(font: fontBold, fontSize: 14),
                      ),
                      pw.Text(
                        DateFormat('dd.MM.yyyy HH:mm').format(DateTime.now()),
                        style: pw.TextStyle(font: font, fontSize: 10,
                            color: PdfColors.grey600),
                      ),
                    ],
                  ),
                  pw.SizedBox(height: 12),
                  pw.Table(
                    border: pw.TableBorder.all(color: PdfColors.grey300, width: 0.5),
                    columnWidths: {
                      0: const pw.FixedColumnWidth(70),   // Plaka
                      1: const pw.FlexColumnWidth(2),      // Firma
                      2: const pw.FlexColumnWidth(1.5),    // Sürücü
                      3: const pw.FixedColumnWidth(90),    // Giriş
                      4: const pw.FixedColumnWidth(90),    // Çıkış
                      5: const pw.FixedColumnWidth(55),    // KM
                      6: const pw.FixedColumnWidth(45),    // Durum
                    },
                    children: [
                      // Başlık
                      pw.TableRow(
                        decoration: const pw.BoxDecoration(color: PdfColors.blueGrey800),
                        children: [
                          for (final baslik in ['Plaka', 'Firma / Yer', 'Sürücü / Ziyaretçi',
                            'Giriş', 'Çıkış', 'KM', 'Durum'])
                            pw.Padding(
                              padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 5),
                              child: pw.Text(baslik,
                                  style: pw.TextStyle(font: fontBold, fontSize: 8,
                                      color: PdfColors.white)),
                            ),
                        ],
                      ),
                      // Veriler
                      ...sayfaLoglar.asMap().entries.map((entry) {
                        final i = entry.key;
                        final log = entry.value;
                        final bg = i.isEven ? PdfColors.white : PdfColors.grey50;
                        int? katKm = (log.girisKm != null && log.cikisKm != null)
                            ? (log.cikisKm! - log.girisKm!).abs()
                            : null;
                        return pw.TableRow(
                          decoration: pw.BoxDecoration(color: bg),
                          children: [
                            _pdfCell(log.plaka, font, bold: true),
                            _pdfCell(log.firma, font),
                            _pdfCell(log.sebep, font),
                            _pdfCell(DateFormat('dd.MM.yy HH:mm').format(log.girisZamani), font),
                            _pdfCell(log.cikisZamani != null
                                ? DateFormat('dd.MM.yy HH:mm').format(log.cikisZamani!)
                                : '—', font),
                            _pdfCell(katKm != null ? '$katKm' : (log.girisKm != null ? '${log.girisKm}' : '—'), font),
                            pw.Padding(
                              padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                              child: pw.Container(
                                padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                decoration: pw.BoxDecoration(
                                  color: log.icerideMi ? PdfColors.orange100 : PdfColors.green100,
                                  borderRadius: pw.BorderRadius.circular(3),
                                ),
                                child: pw.Text(
                                  log.icerideMi ? 'İÇERİDE' : 'ÇIKTI',
                                  style: pw.TextStyle(font: fontBold, fontSize: 7,
                                      color: log.icerideMi ? PdfColors.orange900 : PdfColors.green900),
                                ),
                              ),
                            ),
                          ],
                        );
                      }),
                    ],
                  ),
                  pw.SizedBox(height: 8),
                  pw.Text('Sayfa ${sayfa + 1} / $sayfaSayisi  •  Toplam ${loglar.length} kayıt',
                      style: pw.TextStyle(font: font, fontSize: 9, color: PdfColors.grey600)),
                ],
              );
            },
          ),
        );
      }

      // PDF'i önizle ve paylaş
      await Printing.sharePdf(
        bytes: await pdf.save(),
        filename:
        'saha_raporu_${DateFormat('yyyyMMdd_HHmmss').format(DateTime.now())}.pdf',
      );

      _gecisReklaminiGoster();
    } catch (e) {
      _showSnackBar("PDF oluşturma hatası: $e", Colors.red);
      debugPrint("PDF hatası: $e");
    }
  }

  pw.Widget _pdfCell(String text, pw.Font font, {bool bold = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: pw.Text(text,
          style: pw.TextStyle(font: font, fontSize: 8),
          overflow: pw.TextOverflow.clip),
    );
  }

  // ─── Bildirim ayarları ────────────────────────────────────────────

  Future<void> _gunlukOzetToggle(bool aktif) async {
    setState(() => _gunlukOzetAktif = aktif);
    if (aktif) {
      await BildirimServisi.instance
          .gunlukOzetAyarla(saat: _gunlukOzetSaati, dakika: 0);
      _showSnackBar("Günlük özet bildirimi her gün saat ${_gunlukOzetSaati}:00'da gönderilecek.", Colors.green);
    } else {
      await BildirimServisi.instance.gunlukOzetIptal();
      _showSnackBar("Günlük özet bildirimi kapatıldı.", Colors.orange);
    }
  }

  Future<void> _uzunSureEsiginiDegistir(int yeniEsik) async {
    setState(() => _uzunSureEsigi = yeniEsik);
    _showSnackBar("Uzun süre eşiği $yeniEsik saat olarak güncellendi.", Colors.blue);
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message, style: const TextStyle(color: Colors.white)),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.all(12),
      duration: const Duration(seconds: 3),
    ));
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabSelection);
    _tabController.dispose();
    _plakaController.dispose();
    _surucuController.dispose();
    _baslangicKmController.dispose();
    _gecisReklami?.dispose();
    super.dispose();
  }

  // ─── BUILD ────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft, end: Alignment.bottomRight,
                colors: [Color(0xFF0D1B2A), Color(0xFF1B2838), Color(0xFF0A3D62)],
              ),
            ),
          ),
          Positioned(top: -80, right: -60,
              child: _blurBlob(200, Colors.blue.withValues(alpha: 0.1))),
          Positioned(bottom: 60, left: -80,
              child: _blurBlob(180, Colors.cyan.withValues(alpha: 0.06))),
          SafeArea(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildYonetimTab(),
                _buildGunlukOzetTab(),
                _buildKmRaporTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text("Ayarlar & Raporlar",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 18)),
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.white),
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(color: Colors.black.withValues(alpha: 0.22)),
        ),
      ),
      bottom: TabBar(
        controller: _tabController,
        labelColor: Colors.cyanAccent,
        unselectedLabelColor: Colors.white54,
        indicatorColor: Colors.cyanAccent,
        indicatorWeight: 3,
        labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
        tabs: const [
          Tab(text: "Yönetim", icon: Icon(Icons.settings_rounded, size: 18)),
          Tab(text: "Özet", icon: Icon(Icons.bar_chart_rounded, size: 18)),
          Tab(text: "KM Raporu", icon: Icon(Icons.speed_rounded, size: 18)),
        ],
      ),
    );
  }

  Widget _blurBlob(double size, Color color) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
      child: Container(
          width: size, height: size,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
    );
  }

  // ── TAB 1: YÖNETİM ──────────────────────────────────────────────────

  Widget _buildYonetimTab() {
    final tema = context.watch<TemaServisi>();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Dışa Aktarma
          _sectionLabel("Dışa Aktarma"),
          const SizedBox(height: 10),
          GlassContainer(
            opacity: 0.12, borderRadius: 14,
            border: Border.all(color: Colors.white12),
            child: Column(
              children: [
                _glassListTile(
                  icon: Icons.table_chart_rounded,
                  label: "CSV Olarak Dışa Aktar",
                  subtitle: "Excel uyumlu, tüm kayıtlar",
                  color: Colors.green,
                  onTap: _verileriCsvDisaAktar,
                ),
                Divider(color: Colors.white.withValues(alpha: 0.08), height: 1),
                _glassListTile(
                  icon: Icons.picture_as_pdf_rounded,
                  label: "PDF Raporu Oluştur",
                  subtitle: "Yazdırılabilir tablo formatı",
                  color: Colors.red,
                  onTap: _verileriPdfDisaAktar,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Bildirim Ayarları
          _sectionLabel("Bildirim Ayarları"),
          const SizedBox(height: 10),
          GlassContainer(
            opacity: 0.12, borderRadius: 14,
            border: Border.all(color: Colors.white12),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Uzun süre eşiği
                Row(
                  children: [
                    const Icon(Icons.timer_outlined, color: Colors.amber, size: 18),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Uzun Süre Eşiği",
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
                          Text("$_uzunSureEsigi saatten fazla içeride kalan araçlarda uyarı",
                              style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 11)),
                        ],
                      ),
                    ),
                    DropdownButton<int>(
                      value: _uzunSureEsigi,
                      dropdownColor: const Color(0xFF1E2A3A),
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                      underline: const SizedBox(),
                      items: [2, 3, 4, 6, 8, 12].map((s) =>
                          DropdownMenuItem(value: s, child: Text("$s saat"))).toList(),
                      onChanged: (v) { if (v != null) _uzunSureEsiginiDegistir(v); },
                    ),
                  ],
                ),
                Divider(color: Colors.white.withValues(alpha: 0.1), height: 20),
                // Günlük özet
                Row(
                  children: [
                    const Icon(Icons.notifications_rounded, color: Colors.cyan, size: 18),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Günlük Özet Bildirimi",
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
                          Text("Her gün ${_gunlukOzetSaati}:00'da gönderilir",
                              style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 11)),
                        ],
                      ),
                    ),
                    Switch(
                      value: _gunlukOzetAktif,
                      onChanged: _gunlukOzetToggle,
                      activeThumbColor: Colors.cyanAccent,
                      inactiveThumbColor: Colors.white38,
                    ),
                  ],
                ),
                if (_gunlukOzetAktif) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text("Saat: ", style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 12)),
                      DropdownButton<int>(
                        value: _gunlukOzetSaati,
                        dropdownColor: const Color(0xFF1E2A3A),
                        style: const TextStyle(color: Colors.white, fontSize: 13),
                        underline: const SizedBox(),
                        items: List.generate(24, (i) => i).map((s) =>
                            DropdownMenuItem(value: s, child: Text("$s:00"))).toList(),
                        onChanged: (v) {
                          if (v != null) {
                            setState(() => _gunlukOzetSaati = v);
                            if (_gunlukOzetAktif) {
                              BildirimServisi.instance.gunlukOzetAyarla(saat: v);
                            }
                          }
                        },
                      ),
                    ],
                  ),
                ],
                Divider(color: Colors.white.withValues(alpha: 0.1), height: 20),
                // Test bildirimi
                GestureDetector(
                  onTap: () async {
                    await BildirimServisi.instance.testBildirimiGonder();
                    _showSnackBar("Test bildirimi gönderildi.", Colors.blue);
                  },
                  child: Row(
                    children: [
                      const Icon(Icons.send_rounded, color: Colors.blue, size: 16),
                      const SizedBox(width: 10),
                      Text("Test Bildirimi Gönder",
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 13)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Görünüm
          _sectionLabel("Görünüm"),
          const SizedBox(height: 10),
          GlassContainer(
            opacity: 0.12, borderRadius: 14,
            border: Border.all(color: Colors.white12),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.dark_mode_rounded, color: Colors.cyanAccent, size: 20),
                  title: const Text("Koyu Tema", style: TextStyle(color: Colors.white, fontSize: 14)),
                  trailing: Switch(
                    value: tema.isDark,
                    onChanged: (_) => tema.toggle(),
                    activeThumbColor: Colors.cyanAccent,
                    inactiveThumbColor: Colors.white38,
                  ),
                  dense: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Uygulama
          _sectionLabel("Uygulama"),
          const SizedBox(height: 10),
          GlassContainer(
            opacity: 0.12, borderRadius: 14,
            border: Border.all(color: Colors.white12),
            child: Column(
              children: [
                _navListTile(Icons.help_outline_rounded, "Yardım ve Kılavuz",
                        () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HelpPage()))),
                Divider(color: Colors.white.withValues(alpha: 0.08), height: 1),
                _navListTile(Icons.info_outline_rounded, "Hakkında",
                        () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutPage()))),
                Divider(color: Colors.white.withValues(alpha: 0.08), height: 1),
                _navListTile(Icons.feedback_outlined, "Geri Bildirim Gönder",
                        () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FeedbackPage()))),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Özel Araç Yönetimi
          _sectionLabel("Özel Araç Yönetimi"),
          const SizedBox(height: 12),
          GlassContainer(
            opacity: 0.12, borderRadius: 14,
            border: Border.all(color: Colors.white12),
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _glassTextField(controller: _plakaController, label: "Plaka (Örn: 34 ABC 123)",
                    icon: Icons.pin_rounded,
                    capitalization: TextCapitalization.characters,
                    formatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9A-Za-z\s]')),
                      LengthLimitingTextInputFormatter(10),
                    ]),
                const SizedBox(height: 10),
                _glassTextField(controller: _surucuController, label: "Varsayılan Sürücü",
                    icon: Icons.person_rounded,
                    capitalization: TextCapitalization.words),
                const SizedBox(height: 10),
                _glassTextField(controller: _baslangicKmController, label: "Başlangıç KM",
                    icon: Icons.speed_rounded,
                    keyboardType: TextInputType.number,
                    formatters: [FilteringTextInputFormatter.digitsOnly]),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _ozelPlakaEkle,
                    icon: const Icon(Icons.add_circle_outline_rounded, size: 18),
                    label: const Text("Özel Araç Ekle",
                        style: TextStyle(fontWeight: FontWeight.w700)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0052CC),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          _sectionLabel("Kayıtlı Araçlar (${_ozelPlakalar.length})"),
          const SizedBox(height: 10),
          _ozelPlakalar.isEmpty
              ? Center(child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text("Henüz özel araç eklenmemiş.",
                style: TextStyle(color: Colors.white.withValues(alpha: 0.4))),
          ))
              : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _ozelPlakalar.length,
            itemBuilder: (_, i) => _buildOzelAracCard(_ozelPlakalar[i]),
          ),
        ],
      ),
    );
  }

  // ── TAB 2: GÜNLÜK ÖZET ──────────────────────────────────────────────

  Widget _buildGunlukOzetTab() {
    if (_raporYukleniyor) {
      return const Center(child: CircularProgressIndicator(color: Colors.cyanAccent));
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(child: _statCard(Icons.directions_car_rounded, "Toplam\nGiriş/Çıkış",
                "$_toplamGirisCikis", Colors.blue)),
            const SizedBox(width: 12),
            Expanded(child: _statCard(Icons.location_on_rounded, "Şu An\nİçeride",
                "$_icerdekiAracSayisi", Colors.orange)),
          ]),
          const SizedBox(height: 24),

          _sectionLabel("En Çok Gelen Firmalar"),
          const SizedBox(height: 10),
          _enCokGelenFirmalar.isEmpty
              ? _emptyState("Veri yok.")
              : _rankList(_enCokGelenFirmalar, Colors.blue),

          const SizedBox(height: 24),
          _sectionLabel("En Çok Giriş Yapan Sürücüler"),
          const SizedBox(height: 10),
          _enCokGirisYapanSuruculer.isEmpty
              ? _emptyState("Veri yok.")
              : _rankList(_enCokGirisYapanSuruculer, Colors.purple),
        ],
      ),
    );
  }

  // ── TAB 3: KM RAPORU ────────────────────────────────────────────────

  Widget _buildKmRaporTab() {
    if (_raporYukleniyor) {
      return const Center(child: CircularProgressIndicator(color: Colors.cyanAccent));
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GlassContainer(
            opacity: 0.12, borderRadius: 14,
            border: Border.all(color: Colors.cyan.withValues(alpha: 0.3)),
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.cyan.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.alt_route_rounded, color: Colors.cyanAccent, size: 26),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("${_toplamKatEdilenKm.toStringAsFixed(0)} KM",
                          style: const TextStyle(color: Colors.cyanAccent,
                              fontSize: 26, fontWeight: FontWeight.w800)),
                      Text("Tüm Özel Araçlar Toplam",
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.55), fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _sectionLabel("Araç Bazlı KM Raporu"),
          const SizedBox(height: 10),

          _ozelAracKmRaporu.isEmpty
              ? _emptyState("Özel araç KM verisi bulunamadı.")
              : GlassContainer(
            opacity: 0.1, borderRadius: 14,
            border: Border.all(color: Colors.white12),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _ozelAracKmRaporu.length,
              separatorBuilder: (_, __) =>
                  Divider(color: Colors.white.withValues(alpha: 0.07), height: 1),
              itemBuilder: (context, index) {
                final item = _ozelAracKmRaporu[index];
                final double km = item['toplam_km'] as double;
                final bool isFirst = index == 0;
                return ListTile(
                  dense: true,
                  leading: Container(
                    width: 28, height: 28,
                    decoration: BoxDecoration(
                      color: isFirst
                          ? Colors.cyanAccent.withValues(alpha: 0.25)
                          : Colors.white.withValues(alpha: 0.07),
                      shape: BoxShape.circle,
                    ),
                    child: Center(child: Text("${index + 1}",
                        style: TextStyle(
                            color: isFirst ? Colors.cyanAccent : Colors.white54,
                            fontWeight: FontWeight.w700, fontSize: 12))),
                  ),
                  title: Text(item['plaka'],
                      style: const TextStyle(color: Colors.white,
                          fontWeight: FontWeight.w700, fontSize: 14, letterSpacing: 1.2)),
                  subtitle: Text("${item['gorev_sayisi']} görev",
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.45), fontSize: 11)),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.cyan.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.cyanAccent.withValues(alpha: 0.3)),
                    ),
                    child: Text("${km.toStringAsFixed(0)} km",
                        style: const TextStyle(color: Colors.cyanAccent,
                            fontWeight: FontWeight.w700, fontSize: 13)),
                  ),
                  // Araca tıklayınca geçmiş sayfası
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) =>
                        AracGecmisSayfasi(plaka: item['plaka'])),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ── Yardımcı widgetlar ───────────────────────────────────────────────

  Widget _buildOzelAracCard(OzelPlaka plaka) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: GlassContainer(
        opacity: 0.1, borderRadius: 12,
        border: Border.all(color: Colors.white12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.directions_car_rounded,
                  color: Colors.lightBlueAccent, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) =>
                      AracGecmisSayfasi(plaka: plaka.plaka)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(plaka.plaka,
                        style: const TextStyle(color: Colors.white,
                            fontWeight: FontWeight.w800, fontSize: 15, letterSpacing: 1.5)),
                    FutureBuilder<AracKayit?>(
                      future: _dbService.araciGetir(plaka.plaka),
                      builder: (context, snapshot) {
                        if (snapshot.hasData && snapshot.data != null) {
                          final a = snapshot.data!;
                          return Text(
                            "${a.varsayilanSebep ?? '—'}  •  ${a.sonKm != null ? '${a.sonKm} km' : '—'}",
                            style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 11),
                          );
                        }
                        return Text("Yükleniyor...",
                            style: TextStyle(color: Colors.white.withValues(alpha: 0.35), fontSize: 11));
                      },
                    ),
                  ],
                ),
              ),
            ),
            // Geçmiş butonu
            IconButton(
              icon: Icon(Icons.history_rounded, color: Colors.cyanAccent.withValues(alpha: 0.7), size: 18),
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => AracGecmisSayfasi(plaka: plaka.plaka))),
              padding: const EdgeInsets.all(4),
              constraints: const BoxConstraints(),
            ),
            const SizedBox(width: 4),
            IconButton(
              icon: Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
                ),
                child: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 15),
              ),
              onPressed: () => _ozelPlakaSil(plaka),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _glassListTile({
    required IconData icon,
    required String label,
    String? subtitle,
    required VoidCallback onTap,
    Color? color,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: (color ?? Colors.cyanAccent).withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color ?? Colors.cyanAccent, size: 18),
      ),
      title: Text(label, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500)),
      subtitle: subtitle != null
          ? Text(subtitle, style: TextStyle(color: Colors.white.withValues(alpha: 0.45), fontSize: 11))
          : null,
      trailing: Icon(Icons.arrow_forward_ios_rounded, size: 12, color: Colors.white.withValues(alpha: 0.3)),
      onTap: onTap, dense: true,
    );
  }

  Widget _navListTile(IconData icon, String label, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.cyanAccent.withValues(alpha: 0.8), size: 20),
      title: Text(label, style: const TextStyle(color: Colors.white, fontSize: 14)),
      trailing: Icon(Icons.arrow_forward_ios_rounded, size: 13, color: Colors.white.withValues(alpha: 0.3)),
      onTap: onTap, dense: true,
    );
  }

  Widget _glassTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextCapitalization capitalization = TextCapitalization.none,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? formatters,
  }) {
    return TextField(
      controller: controller,
      textCapitalization: capitalization,
      keyboardType: keyboardType,
      inputFormatters: formatters,
      style: const TextStyle(color: Colors.white, fontSize: 14),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 12),
        prefixIcon: Icon(icon, color: Colors.cyanAccent.withValues(alpha: 0.7), size: 18),
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.15)),
            borderRadius: BorderRadius.circular(10)),
        focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.cyanAccent, width: 1.5),
            borderRadius: BorderRadius.circular(10)),
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.05),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Text(text.toUpperCase(),
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
            color: Colors.cyanAccent.withValues(alpha: 0.8), letterSpacing: 1.5));
  }

  Widget _statCard(IconData icon, String label, String value, Color color) {
    return GlassContainer(
      opacity: 0.12, borderRadius: 14,
      border: Border.all(color: color.withValues(alpha: 0.3)),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 10),
          Text(value, style: TextStyle(color: color, fontSize: 30, fontWeight: FontWeight.w800)),
          Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.55), fontSize: 12, height: 1.3)),
        ],
      ),
    );
  }

  Widget _rankList(List<Map<String, dynamic>> items, Color color) {
    return GlassContainer(
      opacity: 0.1, borderRadius: 14,
      border: Border.all(color: Colors.white12),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length > 10 ? 10 : items.length,
        separatorBuilder: (_, __) =>
            Divider(color: Colors.white.withValues(alpha: 0.07), height: 1),
        itemBuilder: (context, index) {
          final item = items[index];
          final bool isFirst = index == 0;
          return ListTile(
            dense: true,
            leading: Container(
              width: 28, height: 28,
              decoration: BoxDecoration(
                color: isFirst ? color.withValues(alpha: 0.3) : Colors.white.withValues(alpha: 0.07),
                shape: BoxShape.circle,
              ),
              child: Center(child: Text("${index + 1}",
                  style: TextStyle(
                      color: isFirst ? color : Colors.white54,
                      fontWeight: FontWeight.w700, fontSize: 12))),
            ),
            title: Text(item['isim'],
                style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500)),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text("${item['adet']} kayıt",
                  style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600)),
            ),
          );
        },
      ),
    );
  }

  Widget _emptyState(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(message,
            style: TextStyle(color: Colors.white.withValues(alpha: 0.35), fontSize: 13)),
      ),
    );
  }
}