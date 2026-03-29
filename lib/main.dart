// lib/main.dart

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:local_auth/local_auth.dart';
import 'package:provider/provider.dart';
import 'package:saha_giris_cikis/screens/ayarlar_sayfasi.dart';
import 'package:saha_giris_cikis/screens/islem_sayfasi.dart';
import 'package:saha_giris_cikis/screens/kamera_sayfasi.dart';
import 'package:saha_giris_cikis/screens/splash_screen.dart';
import 'package:saha_giris_cikis/services/database_service.dart';
import 'package:saha_giris_cikis/services/tema_servisi.dart';
import 'package:saha_giris_cikis/services/bildirim_servisi.dart';
import 'package:saha_giris_cikis/models/arac_model.dart';
import 'package:intl/intl.dart';
import 'package:saha_giris_cikis/utils/plate_validator.dart';
import 'package:saha_giris_cikis/widgets/banner_reklam.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  await BildirimServisi.instance.initialize();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(
    ChangeNotifierProvider(
      create: (_) => TemaServisi(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final tema = context.watch<TemaServisi>();
    return MaterialApp(
      title: 'Saha Operasyon Takip',
      themeMode: tema.themeMode,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.light,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      darkTheme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.dark,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ─── Biyometrik Kilit Ekranı ─────────────────────────────────────────────────

class BiometrikKilitEkrani extends StatefulWidget {
  final Widget hedefSayfa;
  const BiometrikKilitEkrani({super.key, required this.hedefSayfa});

  @override
  State<BiometrikKilitEkrani> createState() => _BiometrikKilitEkraniState();
}

class _BiometrikKilitEkraniState extends State<BiometrikKilitEkrani> {
  final LocalAuthentication _auth = LocalAuthentication();
  bool _kimlikDogrulanmadi = true;
  bool _kontrolEdiliyor = true;

  @override
  void initState() {
    super.initState();
    _kimlikDogrula();
  }

  Future<void> _kimlikDogrula() async {
    setState(() => _kontrolEdiliyor = true);
    try {
      final bool destekleniyor = await _auth.canCheckBiometrics;
      if (!destekleniyor) {
        // Cihaz biyometriği desteklemiyorsa direkt geç
        if (mounted) setState(() { _kimlikDogrulanmadi = false; _kontrolEdiliyor = false; });
        return;
      }
      final bool dogrulandi = await _auth.authenticate(
        localizedReason: 'Saha Takip uygulamasına erişmek için kimliğinizi doğrulayın',
      );
      if (mounted) setState(() { _kimlikDogrulanmadi = !dogrulandi; _kontrolEdiliyor = false; });
    } catch (e) {
      // Hata durumunda direkt geç
      if (mounted) setState(() { _kimlikDogrulanmadi = false; _kontrolEdiliyor = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_kimlikDogrulanmadi) return widget.hedefSayfa;

    return Scaffold(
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
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.07),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.cyanAccent.withValues(alpha: 0.3)),
                  ),
                  child: const Icon(Icons.fingerprint, color: Colors.cyanAccent, size: 60),
                ),
                const SizedBox(height: 28),
                const Text(
                  "Kimlik Doğrulama",
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Text(
                  "Uygulamaya erişmek için\nparmak izi veya PIN kullanın",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 14, height: 1.5),
                ),
                const SizedBox(height: 32),
                if (_kontrolEdiliyor)
                  const CircularProgressIndicator(color: Colors.cyanAccent)
                else
                  ElevatedButton.icon(
                    onPressed: _kimlikDogrula,
                    icon: const Icon(Icons.lock_open_rounded, size: 18),
                    label: const Text("Tekrar Dene"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0052CC),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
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

// ─── Ana Sayfa ───────────────────────────────────────────────────────────────

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  final TextEditingController _plakaController = TextEditingController();
  final TextEditingController _aramaController = TextEditingController();
  final DatabaseService _dbService = DatabaseService();

  Future<List<GirisLog>>? _girisLoglariFuture;

  late AnimationController _fabAnimController;
  late Animation<double> _fabScaleAnim;

  // Filtre + arama durumu
  String _aktifFiltre = 'tumu';   // 'tumu' | 'icerde' | 'cikti'
  String _aramaMetni = '';

  // Tarih filtresi
  DateTime? _baslangicTarih;
  DateTime? _bitisTarih;

  @override
  void initState() {
    super.initState();
    _fabAnimController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 150));
    _fabScaleAnim = Tween<double>(begin: 1.0, end: 0.94).animate(
        CurvedAnimation(parent: _fabAnimController, curve: Curves.easeInOut));
    _initData();

    // Uzun süre içeride kontrol: uygulama açılışında çalıştır
    WidgetsBinding.instance.addPostFrameCallback((_) {
      BildirimServisi.instance.uzunSureKontrolEt(_dbService, saatEsigi: 4);
    });
  }

  Future<void> _initData() async {
    await _dbService.db;
    await _dbService.refreshOzelPlakalarListesi();
    if (mounted) _refreshLogs();
  }

  void _refreshLogs() {
    setState(() {
      _girisLoglariFuture = _dbService.logFiltreli(
        baslangic: _baslangicTarih,
        bitis: _bitisTarih,
        arananMetin: _aramaMetni.isEmpty ? null : _aramaMetni,
      );
    });
  }

  // ─── Plaka işlemleri ─────────────────────────────────────────────

  Future<void> _manuelGiris() async {
    String plaka = _plakaController.text.trim().toUpperCase().replaceAll(' ', '');
    if (plaka.isEmpty) { _showSnackBar("Plaka boş bırakılamaz.", Colors.redAccent); return; }
    if (!PlateValidator.isValidTurkishPlate(plaka)) {
      _showSnackBar("Geçersiz plaka formatı. Örn: 34 ABC 123", Colors.orange);
      return;
    }
    _plakaController.clear();
    await Navigator.push(context, _fadeRoute(IslemSayfasi(plaka: plaka)));
    _refreshLogs();
  }

  Future<void> _kameraIleGiris() async {
    final String? plaka =
    await Navigator.push<String>(context, _fadeRoute<String>(const KameraSayfasi()));
    if (!mounted) return;
    if (plaka != null && plaka.isNotEmpty) {
      final String temizPlaka = plaka.replaceAll(' ', '');
      if (!PlateValidator.isValidTurkishPlate(temizPlaka)) {
        _showSnackBar("Kamera geçersiz plaka okudu: $plaka. Lütfen manuel deneyin.", Colors.orange);
        return;
      }
      await Navigator.push(context, _fadeRoute(IslemSayfasi(plaka: temizPlaka)));
      if (mounted) _refreshLogs();
    }
  }

  PageRouteBuilder<T> _fadeRoute<T>(Widget page) => PageRouteBuilder<T>(
    pageBuilder: (_, a, __) => page,
    transitionsBuilder: (_, a, __, child) =>
        FadeTransition(opacity: CurvedAnimation(parent: a, curve: Curves.easeOut), child: child),
    transitionDuration: const Duration(milliseconds: 250),
  );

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

  // ─── Tarih filtresi ──────────────────────────────────────────────

  Future<void> _tarihFiltresiSec() async {
    final DateTimeRange? aralik = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 1)),
      initialDateRange: (_baslangicTarih != null && _bitisTarih != null)
          ? DateTimeRange(start: _baslangicTarih!, end: _bitisTarih!)
          : null,
      helpText: "Tarih Aralığı Seç",
      confirmText: "Uygula",
      cancelText: "İptal",
      builder: (context, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: const ColorScheme.dark(
            primary: Colors.cyanAccent,
            onPrimary: Colors.black,
            surface: Color(0xFF1E2A3A),
          ),
        ),
        child: child!,
      ),
    );
    if (aralik != null) {
      setState(() {
        _baslangicTarih = aralik.start;
        _bitisTarih = aralik.end.add(const Duration(hours: 23, minutes: 59));
      });
      _refreshLogs();
    }
  }

  void _tarihFiltresiniTemizle() {
    setState(() { _baslangicTarih = null; _bitisTarih = null; });
    _refreshLogs();
  }

  // ─── İstemci tarafı ek filtre ────────────────────────────────────

  List<GirisLog> _filtreUygula(List<GirisLog> loglar) {
    switch (_aktifFiltre) {
      case 'icerde': return loglar.where((l) => l.icerideMi).toList();
      case 'cikti':  return loglar.where((l) => !l.icerideMi).toList();
      default:       return loglar;
    }
  }

  @override
  void dispose() {
    _plakaController.dispose();
    _aramaController.dispose();
    _fabAnimController.dispose();
    super.dispose();
  }

  // ─── BUILD ────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final tema = context.watch<TemaServisi>();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(tema),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(gradient: tema.bgGradient),
          ),
          Positioned(top: -80, right: -60,
              child: _blurBlob(200, Colors.blue.withValues(alpha: 0.12))),
          Positioned(bottom: 120, left: -80,
              child: _blurBlob(220, Colors.cyan.withValues(alpha: 0.07))),

          SafeArea(
            child: Column(
              children: [
                _buildInputSection(),
                _buildAramaVeFiltreSatiri(),
                _buildTarihFiltreBadge(),
                Expanded(child: _buildLogList()),
                const BannerReklam(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(TemaServisi tema) {
    return AppBar(
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.local_shipping_rounded, color: Colors.cyanAccent, size: 24),
          const SizedBox(width: 8),
          Text("Saha Takip",
              style: TextStyle(
                  color: tema.primaryText,
                  fontWeight: FontWeight.w700,
                  fontSize: 20)),
        ],
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(color: Colors.black.withValues(alpha: 0.22)),
        ),
      ),
      actions: [
        // Tema toggle
        GestureDetector(
          onTap: () => tema.toggle(),
          child: Container(
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: Colors.white24),
            ),
            child: Icon(
              tema.isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              color: Colors.white, size: 18,
            ),
          ),
        ),
        // Ayarlar
        GestureDetector(
          onTap: () async {
            await Navigator.push(context, _fadeRoute(const AyarlarSayfasi()));
            _refreshLogs();
          },
          child: Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: Colors.white24),
            ),
            child: const Icon(Icons.settings_rounded, color: Colors.white, size: 18),
          ),
        ),
      ],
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

  Widget _buildInputSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
      child: Column(
        children: [
          // KAMERA BUTONU
          GestureDetector(
            onTapDown: (_) => _fabAnimController.forward(),
            onTapUp: (_) { _fabAnimController.reverse(); _kameraIleGiris(); },
            onTapCancel: () => _fabAnimController.reverse(),
            child: ScaleTransition(
              scale: _fabScaleAnim,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 13),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00C9FF), Color(0xFF0052CC)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00C9FF).withValues(alpha: 0.28),
                      blurRadius: 18, offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.camera_alt_rounded, color: Colors.white, size: 19),
                    SizedBox(width: 9),
                    Text("KAMERA İLE OKUT",
                        style: TextStyle(color: Colors.white, fontSize: 14,
                            fontWeight: FontWeight.w700, letterSpacing: 1.5)),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 9),

          // MANUEL GİRİŞ
          ClipRRect(
            borderRadius: BorderRadius.circular(13),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(color: Colors.white24),
                ),
                child: TextField(
                  controller: _plakaController,
                  textCapitalization: TextCapitalization.characters,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9A-Za-z\s]')),
                    LengthLimitingTextInputFormatter(11),
                  ],
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700,
                      fontSize: 15, letterSpacing: 2.5),
                  decoration: InputDecoration(
                    labelText: "Manuel Plaka Girişi",
                    labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 13),
                    hintText: "Örn: 34 ABC 123",
                    hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.25), letterSpacing: 1),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                    prefixIcon: const Icon(Icons.pin_rounded, color: Colors.cyanAccent, size: 19),
                    suffixIcon: Container(
                      margin: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                            colors: [Color(0xFF00C9FF), Color(0xFF0052CC)]),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 17),
                        onPressed: _manuelGiris,
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  onSubmitted: (_) => _manuelGiris(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAramaVeFiltreSatiri() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 2, 16, 4),
      child: Row(
        children: [
          // Arama kutusu
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                child: Container(
                  height: 38,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.07),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
                  ),
                  child: TextField(
                    controller: _aramaController,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                    onChanged: (v) {
                      setState(() => _aramaMetni = v);
                      _refreshLogs();
                    },
                    decoration: InputDecoration(
                      hintText: "Plaka, firma, sürücü ara...",
                      hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.3), fontSize: 12),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
                      prefixIcon: Icon(Icons.search_rounded,
                          color: Colors.white.withValues(alpha: 0.4), size: 17),
                      suffixIcon: _aramaMetni.isNotEmpty
                          ? IconButton(
                        icon: Icon(Icons.close_rounded,
                            color: Colors.white.withValues(alpha: 0.4), size: 15),
                        onPressed: () {
                          _aramaController.clear();
                          setState(() => _aramaMetni = '');
                          _refreshLogs();
                        },
                        padding: EdgeInsets.zero,
                      )
                          : null,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          // Tarih filtresi butonu
          GestureDetector(
            onTap: _tarihFiltresiSec,
            child: Container(
              height: 38, width: 38,
              decoration: BoxDecoration(
                color: (_baslangicTarih != null)
                    ? Colors.cyanAccent.withValues(alpha: 0.2)
                    : Colors.white.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: (_baslangicTarih != null)
                      ? Colors.cyanAccent
                      : Colors.white.withValues(alpha: 0.15),
                ),
              ),
              child: Icon(Icons.calendar_month_rounded,
                  color: (_baslangicTarih != null)
                      ? Colors.cyanAccent
                      : Colors.white.withValues(alpha: 0.4),
                  size: 18),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTarihFiltreBadge() {
    if (_baslangicTarih == null) {
      return _buildFilterChips();
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.cyanAccent.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.cyanAccent.withValues(alpha: 0.4)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.calendar_today_rounded, size: 11, color: Colors.cyanAccent),
                const SizedBox(width: 5),
                Text(
                  "${DateFormat('dd.MM').format(_baslangicTarih!)} — ${DateFormat('dd.MM.yy').format(_bitisTarih!)}",
                  style: const TextStyle(color: Colors.cyanAccent, fontSize: 11, fontWeight: FontWeight.w600),
                ),
                const SizedBox(width: 6),
                GestureDetector(
                  onTap: _tarihFiltresiniTemizle,
                  child: const Icon(Icons.close_rounded, size: 13, color: Colors.cyanAccent),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          _buildFilterChips(),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _filterChip('tumu', 'Tümü'),
        const SizedBox(width: 6),
        _filterChip('icerde', 'İçeride'),
        const SizedBox(width: 6),
        _filterChip('cikti', 'Çıktı'),
      ],
    );
  }

  Widget _filterChip(String key, String label) {
    final bool sel = _aktifFiltre == key;
    return GestureDetector(
      onTap: () => setState(() => _aktifFiltre = key),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: sel ? Colors.cyanAccent.withValues(alpha: 0.18) : Colors.white.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: sel ? Colors.cyanAccent : Colors.white24,
              width: sel ? 1.5 : 1.0),
        ),
        child: Text(
          label,
          style: TextStyle(
              color: sel ? Colors.cyanAccent : Colors.white54,
              fontSize: 11,
              fontWeight: sel ? FontWeight.w700 : FontWeight.normal),
        ),
      ),
    );
  }

  Widget _buildLogList() {
    if (_girisLoglariFuture == null) {
      return const Center(child: CircularProgressIndicator(color: Colors.cyanAccent));
    }
    return FutureBuilder<List<GirisLog>>(
      future: _girisLoglariFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: Colors.cyanAccent));
        } else if (snapshot.hasError) {
          return Center(child: Text("Hata: ${snapshot.error}",
              style: const TextStyle(color: Colors.redAccent)));
        }
        final liste = _filtreUygula(snapshot.data ?? []);
        if (liste.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.inbox_rounded, size: 52, color: Colors.white.withValues(alpha: 0.18)),
                const SizedBox(height: 12),
                Text(
                  _aramaMetni.isNotEmpty ? "Aramanızla eşleşen kayıt yok"
                      : _aktifFiltre == 'tumu' ? "Henüz kayıt yok" : "Bu filtrede kayıt yok",
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.35), fontSize: 14),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
          itemCount: liste.length,
          itemBuilder: (context, index) => _buildSwipeableCard(liste[index]),
        );
      },
    );
  }

  // ─── Swipe to action ─────────────────────────────────────────────

  Widget _buildSwipeableCard(GirisLog log) {
    return Dismissible(
      key: ValueKey(log.id),
      direction: DismissDirection.horizontal,

      // Sola kaydır → Düzenle
      background: _swipeBg(
        alignment: Alignment.centerRight,
        color: Colors.purple.withValues(alpha: 0.25),
        icon: Icons.edit_rounded,
        label: "Düzenle",
      ),
      // Sağa kaydır → Hızlı Çıkış (sadece içerideyse)
      secondaryBackground: log.icerideMi
          ? _swipeBg(
        alignment: Alignment.centerLeft,
        color: Colors.red.withValues(alpha: 0.25),
        icon: Icons.exit_to_app_rounded,
        label: "Çıkış",
      )
          : _swipeBg(
        alignment: Alignment.centerLeft,
        color: Colors.grey.withValues(alpha: 0.15),
        icon: Icons.history_rounded,
        label: "Geçmiş",
      ),

      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          // Sağa: çıkış / geçmiş
          if (log.icerideMi) {
            await Navigator.push(context, _fadeRoute(IslemSayfasi(plaka: log.plaka)));
            _refreshLogs();
          } else {
            // Geçmiş sayfasına git
            await Navigator.push(
              context,
              _fadeRoute(_buildAracGecmisPlaceholder(log.plaka)),
            );
          }
        } else {
          // Sola: düzenle
          await Navigator.push(
            context,
            _fadeRoute(IslemSayfasi(plaka: log.plaka, duzenlenecekLog: log)),
          );
          _refreshLogs();
        }
        return false; // Kartı silme, sadece aksiyon tetikle
      },

      child: _buildLogCard(log),
    );
  }

  Widget _swipeBg({
    required AlignmentGeometry alignment,
    required Color color,
    required IconData icon,
    required String label,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 22),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  // NOT: AracGecmisSayfasi import eklenince bunu kaldır
  Widget _buildAracGecmisPlaceholder(String plaka) {
    // AracGecmisSayfasi'ni import ettikten sonra buraya
    // return AracGecmisSayfasi(plaka: plaka);
    // yazın. Şimdilik boş scaffold döndürüyoruz.
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(
        title: Text(plaka, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
      ),
      body: const Center(
          child: Text("AracGecmisSayfasi import edin",
              style: TextStyle(color: Colors.white54))),
    );
  }

  Widget _buildLogCard(GirisLog log) {
    final bool icerde = log.icerideMi;
    final Color accent =
    icerde ? const Color(0xFFFFB347) : const Color(0xFF6BCB77);

    return GestureDetector(
      onTap: () async {
        await Navigator.push(context, _fadeRoute(IslemSayfasi(plaka: log.plaka)));
        _refreshLogs();
      },
      onLongPress: () async {
        await Navigator.push(
            context, _fadeRoute(IslemSayfasi(plaka: log.plaka, duzenlenecekLog: log)));
        _refreshLogs();
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          color: (icerde ? Colors.orange : Colors.green).withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: accent.withValues(alpha: 0.28), width: 1),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: accent.withValues(alpha: 0.35)),
                    ),
                    child: Icon(
                      icerde ? Icons.directions_car_rounded : Icons.check_circle_outline_rounded,
                      color: accent, size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(log.plaka,
                                style: const TextStyle(color: Colors.white,
                                    fontWeight: FontWeight.w800, fontSize: 15, letterSpacing: 1.8)),
                            const Spacer(),
                            _statusBadge(icerde ? "İÇERİDE" : "ÇIKTI", accent),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text("${log.firma}  •  ${log.sebep}",
                            style: TextStyle(color: Colors.white.withValues(alpha: 0.62), fontSize: 12.5),
                            maxLines: 1, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            _timeLabel(Icons.login_rounded,
                                DateFormat('dd.MM HH:mm').format(log.girisZamani)),
                            if (log.cikisZamani != null) ...[
                              const SizedBox(width: 8),
                              _timeLabel(Icons.logout_rounded,
                                  DateFormat('dd.MM HH:mm').format(log.cikisZamani!)),
                            ],
                            if (log.girisKm != null && log.cikisKm != null && log.ozelAracGorevi) ...[
                              const Spacer(),
                              _kmBadge("${log.cikisKm! - log.girisKm!} km"),
                            ] else if (log.girisKm != null && log.ozelAracGorevi) ...[
                              const Spacer(),
                              Text("KM: ${log.girisKm}",
                                  style: TextStyle(color: Colors.white.withValues(alpha: 0.38), fontSize: 11)),
                            ],
                            // Fotoğraf var göstergesi
                            if (log.fotoBytes != null && log.fotoBytes!.isNotEmpty) ...[
                              const SizedBox(width: 6),
                              Icon(Icons.photo_camera_rounded,
                                  size: 13, color: Colors.white.withValues(alpha: 0.35)),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _statusBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Text(text,
          style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 10, letterSpacing: 0.6)),
    );
  }

  Widget _timeLabel(IconData icon, String text) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 11, color: Colors.white38),
      const SizedBox(width: 3),
      Text(text, style: const TextStyle(color: Colors.white38, fontSize: 11)),
    ]);
  }

  Widget _kmBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.blue.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.lightBlueAccent.withValues(alpha: 0.4)),
      ),
      child: Text(text,
          style: const TextStyle(color: Colors.lightBlueAccent, fontSize: 11, fontWeight: FontWeight.w600)),
    );
  }
}