// lib/screens/islem_sayfasi.dart

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:intl/intl.dart';
import 'package:image_picker/image_picker.dart';
import '../services/database_service.dart';
import '../models/arac_model.dart';
import '../widgets/banner_reklam.dart';

class IslemSayfasi extends StatefulWidget {
  final String plaka;
  final GirisLog? duzenlenecekLog;

  const IslemSayfasi({super.key, required this.plaka, this.duzenlenecekLog});

  @override
  State<IslemSayfasi> createState() => _IslemSayfasiState();
}

class _IslemSayfasiState extends State<IslemSayfasi>
    with SingleTickerProviderStateMixin {
  final DatabaseService _dbService = DatabaseService();
  final SpeechToText _speechToText = SpeechToText();
  final ImagePicker _imagePicker = ImagePicker();

  final TextEditingController _field1Controller = TextEditingController();
  final TextEditingController _field2Controller = TextEditingController();
  final TextEditingController _kmController = TextEditingController();
  final TextEditingController _girisKmController = TextEditingController();
  final TextEditingController _cikisKmController = TextEditingController();

  bool _isOzelArac = false;
  bool _aktifIslemVar = false;
  bool _konusuyor = false;
  bool _konusmaMevcut = false;
  bool _isEditMode = false;
  bool _isLoading = true;

  DateTime? _selectedGirisZamani;
  DateTime? _selectedCikisZamani;

  bool _kmReadOnly = false;
  String? _sistemdekiTamKm;
  int? _sonCikisTamKm;

  String _durumMesaji = "Kontrol ediliyor...";
  String _butonMetni = "KAYDET";

  Color _temaRengi = Colors.blue;
  Color _gradientStart = const Color(0xFF1565C0);
  Color _gradientEnd = const Color(0xFF0D47A1);

  // YENİ: Fotoğraf
  Uint8List? _secilenFoto;

  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 350));
    _fadeAnim =
        CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _baslangicKontrolleri();
  }

  Future<void> _baslangicKontrolleri() async {
    await _dbService.db;

    _konusmaMevcut = await _speechToText.initialize(
      onError: (val) { if (mounted) setState(() => _konusuyor = false); },
      onStatus: (val) {
        if (mounted) setState(() => _konusuyor = val == SpeechToText.listeningStatus);
      },
    );

    _isOzelArac = await _dbService.ozelAracMi(widget.plaka);

    if (widget.duzenlenecekLog != null) {
      _setupEditMode();
    } else {
      await _setupNewEntryMode();
    }

    if (mounted) {
      setState(() => _isLoading = false);
      _animController.forward();
    }
  }

  void _setupEditMode() {
    final log = widget.duzenlenecekLog!;
    setState(() {
      _isEditMode = true;
      _durumMesaji = "KAYIT DÜZENLEME";
      _butonMetni = "GÜNCELLE";
      _temaRengi = Colors.purple;
      _gradientStart = const Color(0xFF7B1FA2);
      _gradientEnd = const Color(0xFF4A148C);

      _field1Controller.text = log.firma;
      _field2Controller.text = log.sebep;
      _selectedGirisZamani = log.girisZamani;
      _selectedCikisZamani = log.cikisZamani;
      if (log.girisKm != null) _girisKmController.text = log.girisKm.toString();
      if (log.cikisKm != null) _cikisKmController.text = log.cikisKm.toString();
      if (log.fotoBytes != null && log.fotoBytes!.isNotEmpty) {
        _secilenFoto = Uint8List.fromList(log.fotoBytes!);
      }
    });
  }

  Future<void> _setupNewEntryMode() async {
    GirisLog? aktifKayit = await _dbService.sonAcikKaydiGetir(widget.plaka, _isOzelArac);
    AracKayit? aracKart = await _dbService.araciGetir(widget.plaka);

    if (mounted) {
      setState(() {
        if (_isOzelArac) {
          if (aktifKayit != null) {
            _aktifIslemVar = true;
            _durumMesaji = "GÖREVDEN DÖNÜŞ";
            _butonMetni = "DÖNÜŞÜ TAMAMLA (GİRİŞ)";
            _temaRengi = Colors.green;
            _gradientStart = const Color(0xFF2E7D32);
            _gradientEnd = const Color(0xFF1B5E20);
            _field1Controller.text = _ilkHarfleriBuyut(aktifKayit.firma);
            _field2Controller.text = _ilkHarfleriBuyut(aktifKayit.sebep);
            _kmReadOnly = false;
            _sonCikisTamKm = aktifKayit.girisKm;
            if (aracKart != null && aracKart.sonKm != null) {
              _sistemdekiTamKm = aracKart.sonKm.toString();
              _kmController.text =
                  (aracKart.sonKm! % 1000).toString().padLeft(3, '0');
            }
          } else {
            _aktifIslemVar = false;
            _durumMesaji = "GÖREVE ÇIKIŞ";
            _butonMetni = "GÖREVE BAŞLA (ÇIKIŞ)";
            _temaRengi = Colors.orange[800]!;
            _gradientStart = const Color(0xFFE65100);
            _gradientEnd = const Color(0xFFBF360C);
            if (aracKart != null) {
              _field2Controller.text =
                  _ilkHarfleriBuyut(aracKart.varsayilanSebep ?? "");
              if (aracKart.sonKm != null) {
                _kmController.text = aracKart.sonKm.toString();
                _sistemdekiTamKm = aracKart.sonKm.toString();
              }
            }
          }
        } else {
          if (aktifKayit != null) {
            _aktifIslemVar = true;
            _durumMesaji = "ZİYARETÇİ ÇIKIŞI";
            _butonMetni = "ÇIKIŞ YAP";
            _temaRengi = Colors.red;
            _gradientStart = const Color(0xFFC62828);
            _gradientEnd = const Color(0xFFB71C1C);
            _field1Controller.text = _ilkHarfleriBuyut(aktifKayit.firma);
            _field2Controller.text = _ilkHarfleriBuyut(aktifKayit.sebep);
          } else {
            _aktifIslemVar = false;
            _durumMesaji = "ZİYARETÇİ GİRİŞİ";
            _butonMetni = "GİRİŞ YAP";
            _temaRengi = Colors.blue;
            _gradientStart = const Color(0xFF1565C0);
            _gradientEnd = const Color(0xFF0D47A1);
            if (aracKart != null) {
              _field1Controller.text = _ilkHarfleriBuyut(aracKart.firma);
              _field2Controller.text =
                  _ilkHarfleriBuyut(aracKart.varsayilanSebep ?? "");
            }
          }
        }
      });
    }
  }

  String _ilkHarfleriBuyut(String metin) {
    if (metin.isEmpty) return "";
    return metin.split(' ').map((k) {
      if (k.isEmpty) return "";
      return "${k[0].toUpperCase()}${k.substring(1).toLowerCase()}";
    }).join(' ');
  }

  // ─── Fotoğraf çekme / seçme ──────────────────────────────────────

  Future<void> _fotoCek() async {
    final status = await Permission.camera.request();
    if (!status.isGranted) {
      _showErrorSnackBar("Kamera izni verilmedi.");
      return;
    }
    if (!mounted) return;

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E2A3A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 36, height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.camera_alt_rounded, color: Colors.cyanAccent),
              title: const Text("Fotoğraf Çek", style: TextStyle(color: Colors.white)),
              onTap: () async {
                Navigator.pop(ctx);
                await _fotografSec(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_rounded, color: Colors.cyanAccent),
              title: const Text("Galeriden Seç", style: TextStyle(color: Colors.white)),
              onTap: () async {
                Navigator.pop(ctx);
                await _fotografSec(ImageSource.gallery);
              },
            ),
            if (_secilenFoto != null)
              ListTile(
                leading: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
                title: const Text("Fotoğrafı Kaldır", style: TextStyle(color: Colors.redAccent)),
                onTap: () {
                  Navigator.pop(ctx);
                  setState(() => _secilenFoto = null);
                },
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Future<void> _fotografSec(ImageSource source) async {
    try {
      final XFile? file = await _imagePicker.pickImage(
        source: source,
        maxWidth: 800,   // Thumbnail boyutu
        maxHeight: 600,
        imageQuality: 70, // ~50-100KB
      );
      if (file == null) return;
      final bytes = await file.readAsBytes();
      setState(() => _secilenFoto = bytes);
    } catch (e) {
      _showErrorSnackBar("Fotoğraf alınamadı: $e");
    }
  }

  // ─── Ses girişi ──────────────────────────────────────────────────

  Future<void> _dinleVeYaz(TextEditingController controller,
      {bool isNumeric = false}) async {
    if (!_konusmaMevcut) { _showErrorSnackBar("Sesli giriş kullanılamıyor."); return; }
    if (_konusuyor) {
      await _speechToText.stop();
      setState(() => _konusuyor = false);
    } else {
      bool hasPermission = await _speechToText.hasPermission;
      if (!hasPermission) {
        _showErrorSnackBar("Mikrofon izni verilmedi.");
        await openAppSettings();
        return;
      }
      setState(() => _konusuyor = true);
      controller.clear();
      await _speechToText.listen(
        localeId: "tr_TR",
        onResult: (result) {
          setState(() {
            String gelenMetin = result.recognizedWords;
            if (isNumeric) {
              gelenMetin = gelenMetin.replaceAll(RegExp(r'[^0-9]'), '');
            } else {
              gelenMetin = _ilkHarfleriBuyut(gelenMetin);
            }
            controller.text = gelenMetin;
            controller.selection = TextSelection.fromPosition(
                TextPosition(offset: controller.text.length));
            if (result.finalResult) _konusuyor = false;
          });
        },
        listenFor: const Duration(seconds: 10),
        pauseFor: const Duration(seconds: 3),
      );
    }
  }

  Future<void> _pickDateTime(bool isGiris) async {
    DateTime initialDate = isGiris
        ? (_selectedGirisZamani ?? DateTime.now())
        : (_selectedCikisZamani ?? DateTime.now());
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (pickedDate != null && mounted) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(initialDate),
      );
      if (pickedTime != null) {
        setState(() {
          final finalDT = DateTime(pickedDate.year, pickedDate.month,
              pickedDate.day, pickedTime.hour, pickedTime.minute);
          if (isGiris) {
            _selectedGirisZamani = finalDT;
          } else {
            _selectedCikisZamani = finalDT;
          }
        });
      }
    }
  }

  // ─── İşlem kaydetme ──────────────────────────────────────────────

  Future<void> _islemYap() async {
    if (_isEditMode) {
      final log = widget.duzenlenecekLog!;
      log.firma = _field1Controller.text;
      log.sebep = _field2Controller.text;
      log.girisZamani = _selectedGirisZamani ?? log.girisZamani;
      log.cikisZamani = _selectedCikisZamani;
      if (_girisKmController.text.isNotEmpty) {
        log.girisKm = int.tryParse(_girisKmController.text);
      }
      if (_cikisKmController.text.isNotEmpty) {
        log.cikisKm = int.tryParse(_cikisKmController.text);
      }
      log.icerideMi = (log.cikisZamani == null);
      if (_secilenFoto != null) log.fotoBytes = _secilenFoto!.toList();
      await _dbService.kayitGuncelle(log);
      _showSnackBar("Kayıt güncellendi.", Colors.green);
      if (mounted) Navigator.pop(context);
      return;
    }

    if (_field1Controller.text.isEmpty ||
        _field2Controller.text.isEmpty ||
        (_isOzelArac && _kmController.text.isEmpty)) {
      _showErrorSnackBar("Tüm alanları doldurun.");
      return;
    }

    int? girisKm;
    int? cikisKm;
    int sistemTamKm = int.tryParse(_sistemdekiTamKm ?? "0") ?? 0;

    if (_isOzelArac) {
      String girilenKmText = _kmController.text.trim();
      if (girilenKmText.isEmpty) { _showErrorSnackBar("KM bilgisi boş bırakılamaz."); return; }

      // finalKm: null olmayan int — parse sonrası null ise erken çıkılıyor
      late final int finalKm;
      if (girilenKmText.length >= 4) {
        final parsed = int.tryParse(girilenKmText);
        if (parsed == null || parsed < 0) { _showErrorSnackBar("Geçersiz KM formatı."); return; }
        finalKm = parsed;
      } else if (girilenKmText.isNotEmpty) {
        final girilenSon3Hane = int.tryParse(girilenKmText.padLeft(3, '0'));
        if (girilenSon3Hane == null) { _showErrorSnackBar("Geçersiz KM formatı."); return; }
        final sistemBasBin = sistemTamKm ~/ 1000;
        if (girilenSon3Hane < (sistemTamKm % 1000)) {
          finalKm = (sistemBasBin + 1) * 1000 + girilenSon3Hane;
        } else {
          finalKm = sistemBasBin * 1000 + girilenSon3Hane;
        }
      } else { _showErrorSnackBar("KM bilgisi eksik."); return; }

      if (_aktifIslemVar && finalKm < _sonCikisTamKm!) {
        _showErrorSnackBar("Dönüş KM'si ($finalKm) çıkış KM'sinden ($_sonCikisTamKm) küçük olamaz.");
        return;
      }

      final int karsilastirmaKm = _aktifIslemVar ? _sonCikisTamKm! : sistemTamKm;
      if (finalKm > karsilastirmaKm + 2000) {
        bool? onay = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: const Color(0xFF1E2A3A),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: const Text("KM Sıçrama Uyarısı", style: TextStyle(color: Colors.white)),
            content: Text(
              "Girilen KM ($finalKm) bir önceki kayıttan ($karsilastirmaKm) çok farklı. (${finalKm - karsilastirmaKm} KM fark)\nYine de kaydetmek istiyor musunuz?",
              style: const TextStyle(color: Colors.white70),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text("Vazgeç")),
              ElevatedButton(
                onPressed: () => Navigator.pop(ctx, true),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                child: const Text("Yine de Kaydet"),
              ),
            ],
          ),
        );
        if (onay != true) return;
      }

      if (_aktifIslemVar) { cikisKm = finalKm; girisKm = _sonCikisTamKm; }
      else { girisKm = finalKm; }
    }

    final List<int>? fotoList = _secilenFoto?.toList();

    if (_aktifIslemVar) {
      await _dbService.kayitCikisYap(
        plaka: widget.plaka,
        firma: _field1Controller.text,
        sebep: _field2Controller.text,
        cikisKm: cikisKm,
        fotoBytes: fotoList,
      );
      _showSnackBar("Çıkış/Dönüş işlemi kaydedildi.", Colors.green);
    } else {
      await _dbService.kayitGirisYap(
        plaka: widget.plaka,
        firma: _field1Controller.text,
        sebep: _field2Controller.text,
        girisKm: girisKm,
        ozelAracGorevi: _isOzelArac,
        fotoBytes: fotoList,
      );
      _showSnackBar("Giriş/Çıkış işlemi kaydedildi.", Colors.green);
    }

    if (mounted) Navigator.pop(context);
  }

  Future<void> _kayitSil() async {
    bool? onay = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E2A3A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Kaydı Sil", style: TextStyle(color: Colors.white)),
        content: const Text("Bu kaydı tamamen silmek istediğinize emin misiniz?",
            style: TextStyle(color: Colors.white70)),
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
    if (onay == true && widget.duzenlenecekLog != null) {
      await _dbService.kayitSil(widget.duzenlenecekLog!.id);
      _showSnackBar("Kayıt silindi.", Colors.red);
      if (mounted) Navigator.pop(context);
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: Colors.red,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.all(12),
      duration: const Duration(seconds: 4),
    ));
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.all(12),
      duration: const Duration(seconds: 3),
    ));
  }

  @override
  void dispose() {
    _field1Controller.dispose();
    _field2Controller.dispose();
    _kmController.dispose();
    _girisKmController.dispose();
    _cikisKmController.dispose();
    _speechToText.stop();
    _animController.dispose();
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
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF0D1B2A),
                  const Color(0xFF1B2838),
                  _gradientEnd.withValues(alpha: 0.6),
                ],
              ),
            ),
          ),
          Positioned(
            top: -100, right: -60,
            child: _colorBlob(220, _temaRengi.withValues(alpha: 0.15)),
          ),
          SafeArea(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator(color: Colors.cyanAccent))
                : FadeTransition(
                    opacity: _fadeAnim,
                    child: Column(
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (_isEditMode) _buildEditModeTimeSection()
                                else _buildStatusBanner(),
                                const SizedBox(height: 20),
                                _buildInputCard(
                                  controller: _field1Controller,
                                  label: _isOzelArac ? "Gidilecek Yer / Firma" : "Firma Adı",
                                  icon: Icons.business_rounded,
                                ),
                                const SizedBox(height: 14),
                                _buildInputCard(
                                  controller: _field2Controller,
                                  label: _isOzelArac ? "Görevli Sürücü Adı" : "Ziyaretçi Adı / Açıklama",
                                  icon: Icons.person_rounded,
                                ),
                                if (_isOzelArac) ...[
                                  const SizedBox(height: 14),
                                  if (_isEditMode)
                                    Row(children: [
                                      Expanded(child: _buildGenericInputCard(controller: _girisKmController, label: "Giriş KM", icon: Icons.arrow_downward_rounded)),
                                      const SizedBox(width: 12),
                                      Expanded(child: _buildGenericInputCard(controller: _cikisKmController, label: "Çıkış KM", icon: Icons.arrow_upward_rounded)),
                                    ])
                                  else
                                    _buildKmCard(),
                                ],
                                const SizedBox(height: 14),
                                // YENİ: Fotoğraf bölümü
                                _buildFotoSection(),
                                const SizedBox(height: 28),
                                _buildActionButton(),
                              ],
                            ),
                          ),
                        ),
                        const BannerReklam(),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Text(
        _isEditMode ? "Düzenle: ${widget.plaka}" : widget.plaka,
        style: const TextStyle(
          color: Colors.white, fontWeight: FontWeight.w800,
          fontSize: 20, letterSpacing: 1.5,
        ),
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.white),
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(color: Colors.black.withValues(alpha: 0.22)),
        ),
      ),
      actions: [
        if (_isEditMode)
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.red.withValues(alpha: 0.4)),
              ),
              child: const Icon(Icons.delete_rounded, color: Colors.redAccent, size: 18),
            ),
            onPressed: _kayitSil,
          ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _colorBlob(double size, Color color) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 70, sigmaY: 70),
      child: Container(
          width: size, height: size,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
    );
  }

  Widget _buildStatusBanner() {
    IconData icon = _isOzelArac
        ? (_aktifIslemVar ? Icons.home_rounded : Icons.directions_car_rounded)
        : (_aktifIslemVar ? Icons.exit_to_app_rounded : Icons.login_rounded);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [_gradientStart.withValues(alpha: 0.4), _gradientEnd.withValues(alpha: 0.3)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _temaRengi.withValues(alpha: 0.4)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _temaRengi.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: _temaRengi, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_durumMesaji,
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w800,
                            color: _temaRengi, letterSpacing: 0.5)),
                    Text(_isOzelArac ? "Özel Araç" : "Ziyaretçi Aracı",
                        style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.55), fontSize: 12)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: _temaRengi.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: _temaRengi.withValues(alpha: 0.4)),
                ),
                child: Text(
                  _isOzelArac ? "ÖZEL" : "ZİYARETÇİ",
                  style: TextStyle(
                      color: _temaRengi, fontWeight: FontWeight.w700,
                      fontSize: 10, letterSpacing: 1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEditModeTimeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("DÜZENLEME MODU",
            style: TextStyle(
                fontSize: 13, fontWeight: FontWeight.w700,
                color: _temaRengi, letterSpacing: 1.5)),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: _timePickerCard("Giriş Zamanı", _selectedGirisZamani, true)),
          const SizedBox(width: 12),
          Expanded(child: _timePickerCard("Çıkış Zamanı", _selectedCikisZamani, false)),
        ]),
      ],
    );
  }

  Widget _timePickerCard(String label, DateTime? dt, bool isGiris) {
    return GestureDetector(
      onTap: () => _pickDateTime(isGiris),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 11)),
            const SizedBox(height: 4),
            Text(
              dt != null ? DateFormat('dd.MM.yy HH:mm').format(dt) : "Seçilmedi",
              style: TextStyle(
                  color: dt != null ? Colors.white : Colors.white38,
                  fontWeight: FontWeight.w600, fontSize: 13),
            ),
            const SizedBox(height: 4),
            Icon(Icons.calendar_today_rounded, size: 14, color: _temaRengi.withValues(alpha: 0.7)),
          ],
        ),
      ),
    );
  }

  Widget _buildInputCard({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.07),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
          ),
          child: TextField(
            controller: controller,
            textCapitalization: TextCapitalization.words,
            style: const TextStyle(color: Colors.white, fontSize: 15),
            decoration: InputDecoration(
              labelText: label,
              labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 13),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              prefixIcon: Icon(icon, color: _temaRengi.withValues(alpha: 0.8), size: 20),
              suffixIcon: IconButton(
                icon: Icon(
                  _konusuyor ? Icons.mic_rounded : Icons.mic_none_rounded,
                  color: _konusuyor ? Colors.redAccent : Colors.white38,
                  size: 20,
                ),
                onPressed: () => _dinleVeYaz(controller),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGenericInputCard({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.07),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
          ),
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            style: const TextStyle(color: Colors.white, fontSize: 15),
            decoration: InputDecoration(
              labelText: label,
              labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 13),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              prefixIcon: Icon(icon, color: _temaRengi.withValues(alpha: 0.8), size: 18),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildKmCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
              ),
              child: TextField(
                controller: _kmController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                readOnly: _kmReadOnly,
                style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
                decoration: InputDecoration(
                  labelText: "KM (Tamamını veya Son 3 Hanesini Girin)",
                  labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 12),
                  hintText: "Örn: 125123 veya 123",
                  hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.25)),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  prefixIcon: Icon(Icons.speed_rounded, color: _temaRengi.withValues(alpha: 0.8), size: 20),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _konusuyor ? Icons.mic_rounded : Icons.mic_none_rounded,
                      color: _konusuyor ? Colors.redAccent : Colors.white38,
                      size: 20,
                    ),
                    onPressed: _kmReadOnly ? null : () => _dinleVeYaz(_kmController, isNumeric: true),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (_sistemdekiTamKm != null)
          Padding(
            padding: const EdgeInsets.only(top: 6, left: 4),
            child: Row(
              children: [
                Icon(Icons.info_outline_rounded, size: 13, color: Colors.white.withValues(alpha: 0.4)),
                const SizedBox(width: 5),
                Text("Sistemdeki son KM: $_sistemdekiTamKm",
                    style: TextStyle(fontSize: 12, color: Colors.white.withValues(alpha: 0.45))),
              ],
            ),
          ),
      ],
    );
  }

  // YENİ: Fotoğraf bölümü
  Widget _buildFotoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_secilenFoto != null) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Stack(
              children: [
                Image.memory(
                  _secilenFoto!,
                  width: double.infinity,
                  height: 160,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 8, right: 8,
                  child: GestureDetector(
                    onTap: () => setState(() => _secilenFoto = null),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.close_rounded, color: Colors.white, size: 16),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 8, right: 8,
                  child: GestureDetector(
                    onTap: _fotoCek,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.edit_rounded, color: Colors.white, size: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ] else
          GestureDetector(
            onTap: _fotoCek,
            child: Container(
              width: double.infinity,
              height: 56,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.15),
                  style: BorderStyle.solid,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_a_photo_rounded,
                      color: Colors.white.withValues(alpha: 0.4), size: 18),
                  const SizedBox(width: 8),
                  Text(
                    "Araç fotoğrafı ekle (isteğe bağlı)",
                    style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.4), fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildActionButton() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [_gradientStart, _gradientEnd],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: _temaRengi.withValues(alpha: 0.35),
              blurRadius: 18,
              offset: const Offset(0, 6)),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: _islemYap,
        icon: Icon(
          _isEditMode
              ? Icons.save_rounded
              : (_aktifIslemVar ? Icons.exit_to_app_rounded : Icons.login_rounded),
          color: Colors.white, size: 20,
        ),
        label: Text(_butonMetni,
            style: const TextStyle(
                fontSize: 15, fontWeight: FontWeight.w700,
                color: Colors.white, letterSpacing: 0.8)),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }
}
