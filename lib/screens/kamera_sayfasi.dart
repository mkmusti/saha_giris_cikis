// lib/screens/kamera_sayfasi.dart
//
// Hem OCR (plaka okuma) hem de QR kod desteği eklenmiştir.
// QR modunda barkod/QR kodu okur ve plaka olarak döndürür.

import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../widgets/banner_reklam.dart';
import '../widgets/glass_container.dart';
import '../utils/plate_validator.dart';

List<CameraDescription> _cameras = [];

Future<void> initializeCameras() async {
  if (_cameras.isEmpty) {
    try {
      _cameras = await availableCameras();
    } catch (e) {
      debugPrint("Kamera listesi alınamadı: $e");
    }
  }
}

enum KameraModuType { ocr, qr }

class KameraSayfasi extends StatefulWidget {
  const KameraSayfasi({super.key});

  @override
  State<KameraSayfasi> createState() => _KameraSayfasiState();
}

class _KameraSayfasiState extends State<KameraSayfasi>
    with WidgetsBindingObserver {

  // ─── OCR modu değişkenleri ────────────────────────────────────────
  CameraController? _controller;
  final TextRecognizer _textRecognizer =
      TextRecognizer(script: TextRecognitionScript.latin);
  bool _isBusy = false;
  bool _foundPlate = false;
  String _foundPlateText = '';

  bool _isFlashOn = false;
  double _currentZoomLevel = 1.0;
  double _minAvailableZoom = 1.0;
  double _maxAvailableZoom = 1.0;
  bool _isZoomSupported = false;

  int _frameCounter = 0;
  int _emptyReadCount = 0;

  // ─── Mod seçimi ───────────────────────────────────────────────────
  KameraModuType _aktifMod = KameraModuType.ocr;

  // ─── QR modu değişkenleri ─────────────────────────────────────────
  MobileScannerController? _qrController;
  bool _qrBulustu = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _setupCamera());
  }

  // ─── OCR Kamera Kurulum ───────────────────────────────────────────

  Future<void> _setupCamera() async {
    await initializeCameras();
    if (_cameras.isEmpty) {
      if (mounted) {
        _showSnackBar("Kamera bulunamadı.");
        Navigator.pop(context);
      }
      return;
    }

    _controller = CameraController(
      _cameras[0],
      ResolutionPreset.high,
      enableAudio: false,
      imageFormatGroup: Platform.isAndroid
          ? ImageFormatGroup.yuv420
          : ImageFormatGroup.bgra8888,
    );

    try {
      await _controller!.initialize();

      try {
        _minAvailableZoom = await _controller!.getMinZoomLevel();
        _maxAvailableZoom = await _controller!.getMaxZoomLevel();
        _isZoomSupported = (_maxAvailableZoom > _minAvailableZoom);
        double initialZoom = math.min(_maxAvailableZoom, 1.5);
        await _controller!.setZoomLevel(initialZoom);
        _currentZoomLevel = initialZoom;
      } catch (_) {}

      try {
        await _controller!.setFocusMode(FocusMode.auto);
        await _controller!.setExposureMode(ExposureMode.auto);
        await _controller!.setFlashMode(FlashMode.off);
      } catch (_) {}

      if (!mounted) return;
      setState(() {});

      _controller!.startImageStream((image) {
        if (!_isBusy && !_foundPlate && _aktifMod == KameraModuType.ocr) {
          _isBusy = true;
          _recognizeText(image);
        }
      });
    } catch (e) {
      debugPrint("Kamera başlatma hatası: $e");
      if (mounted) _showSnackBar("Kamera başlatılamadı.");
    }
  }

  // ─── Mod geçişi ───────────────────────────────────────────────────

  void _modDegistir(KameraModuType yeniMod) {
    if (yeniMod == _aktifMod) return;

    setState(() {
      _aktifMod = yeniMod;
      _foundPlate = false;
      _foundPlateText = '';
      _qrBulustu = false;
    });

    if (yeniMod == KameraModuType.qr) {
      // OCR stream'ini durdur, QR controller'ı başlat
      _controller?.stopImageStream();
      _qrController = MobileScannerController(
        detectionSpeed: DetectionSpeed.noDuplicates,
        returnImage: false,
      );
    } else {
      // QR'dan OCR'a dön
      _qrController?.dispose();
      _qrController = null;
      _setupCamera();
    }
  }

  // ─── OCR işlemleri ───────────────────────────────────────────────

  Future<void> _toggleFlash() async {
    if (_controller == null) return;
    try {
      if (_isFlashOn) {
        await _controller!.setFlashMode(FlashMode.off);
        setState(() => _isFlashOn = false);
      } else {
        await _controller!.setFlashMode(FlashMode.torch);
        setState(() => _isFlashOn = true);
      }
    } catch (_) {}
  }

  Future<void> _recognizeText(CameraImage image) async {
    final inputImage = _inputImageFromCameraImage(image);
    if (inputImage == null) { _isBusy = false; return; }

    try {
      final recognizedText = await _textRecognizer.processImage(inputImage);
      String detectedPlate = _extractPlate(recognizedText.text);

      if (detectedPlate.isNotEmpty) {
        await _controller?.stopImageStream();
        if (mounted) {
          setState(() { _foundPlate = true; _foundPlateText = detectedPlate; });
          Future.delayed(const Duration(milliseconds: 900), () {
            if (mounted) Navigator.pop(context, detectedPlate);
          });
        }
      } else {
        _yonetOtomatikZoom(recognizedText);
      }
    } catch (e) {
      debugPrint("OCR Hatası: $e");
    } finally {
      if (!_foundPlate) _isBusy = false;
    }
  }

  void _yonetOtomatikZoom(RecognizedText text) {
    if (!_isZoomSupported) return;
    _frameCounter++;
    if (_frameCounter % 5 != 0) return;
    bool metinVar = text.text.isNotEmpty;
    if (metinVar) {
      _emptyReadCount = 0;
      double hedefMax = math.min(_maxAvailableZoom, 3.0);
      if (_currentZoomLevel < hedefMax) {
        _setZoom(_currentZoomLevel + 0.1);
      } else {
        _setZoom(_minAvailableZoom);
      }
    } else {
      _emptyReadCount++;
      if (_emptyReadCount > 10 && _currentZoomLevel > _minAvailableZoom) {
        _setZoom(_currentZoomLevel - 0.2);
      }
    }
  }

  void _setZoom(double zoom) {
    double target = math.max(_minAvailableZoom, math.min(zoom, _maxAvailableZoom));
    try { _controller!.setZoomLevel(target); _currentZoomLevel = target; } catch (_) {}
  }

  InputImage? _inputImageFromCameraImage(CameraImage image) {
    try {
      final camera = _cameras[0];
      final sensorOrientation = camera.sensorOrientation;
      InputImageRotation? rotation;
      if (Platform.isIOS) {
        rotation = InputImageRotationValue.fromRawValue(sensorOrientation);
      } else if (Platform.isAndroid) {
        var rc = _rotationCompensations[sensorOrientation];
        if (rc == null) return null;
        rotation = InputImageRotationValue.fromRawValue(rc);
      }
      if (rotation == null) return null;
      final format = InputImageFormatValue.fromRawValue(image.format.raw);
      if (format == null) return null;
      if (image.planes.length != 1 && Platform.isAndroid) {
        return InputImage.fromBytes(
          bytes: _concatenatePlanes(image.planes),
          metadata: InputImageMetadata(
            size: Size(image.width.toDouble(), image.height.toDouble()),
            rotation: rotation,
            format: InputImageFormat.nv21,
            bytesPerRow: image.planes.first.bytesPerRow,
          ),
        );
      }
      return InputImage.fromBytes(
        bytes: image.planes.first.bytes,
        metadata: InputImageMetadata(
          size: Size(image.width.toDouble(), image.height.toDouble()),
          rotation: rotation,
          format: format,
          bytesPerRow: image.planes.first.bytesPerRow,
        ),
      );
    } catch (_) { return null; }
  }

  Uint8List _concatenatePlanes(List<Plane> planes) {
    final WriteBuffer allBytes = WriteBuffer();
    for (var plane in planes) {
      allBytes.putUint8List(plane.bytes);
    }
    return allBytes.done().buffer.asUint8List();
  }

  final _rotationCompensations = <int, int>{0: 0, 90: 90, 180: 270, 270: 180};

  String _extractPlate(String text) {
    String cleanText =
        text.replaceAll(RegExp(r'[^0-9a-zA-Z]'), '').toUpperCase();
    final RegExp plateRegex =
        RegExp(r'(0[1-9]|[1-7][0-9]|8[0-1])([A-Z]{1,3})(\d{2,4})');
    final matches = plateRegex.allMatches(cleanText);
    for (final m in matches) {
      String plate = m.group(0)!;
      if (plate.length >= 5 && plate.length <= 9) return plate;
    }
    return '';
  }

  // ─── QR kod işleme ────────────────────────────────────────────────

  void _qrKoduIsle(BarcodeCapture capture) {
    if (_qrBulustu) return;
    final barcodes = capture.barcodes;
    for (final barcode in barcodes) {
      final String? deger = barcode.rawValue;
      if (deger == null || deger.isEmpty) continue;

      // QR içeriğini temizleyerek plaka formatında mı kontrol et
      final temiz = deger.replaceAll(' ', '').toUpperCase();
      if (PlateValidator.isValidTurkishPlate(temiz)) {
        setState(() { _qrBulustu = true; });
        Future.delayed(const Duration(milliseconds: 700), () {
          if (mounted) Navigator.pop(context, temiz);
        });
        return;
      }

      // Plaka değilse ham değeri döndür (manuel düzenleme için)
      setState(() { _qrBulustu = true; _foundPlateText = temiz; });
      Future.delayed(const Duration(milliseconds: 700), () {
        if (mounted) Navigator.pop(context, temiz);
      });
      return;
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive) {
      _controller?.dispose();
      _qrController?.dispose();
    } else if (state == AppLifecycleState.resumed) {
      if (_aktifMod == KameraModuType.ocr) _setupCamera();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    _textRecognizer.close();
    _qrController?.dispose();
    super.dispose();
  }

  // ─── BUILD ────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final bool ocrHazir =
        _controller != null && _controller!.value.isInitialized;

    if (_aktifMod == KameraModuType.ocr && !ocrHazir) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(
            child: CircularProgressIndicator(color: Colors.white)),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ── Kamera görüntüsü ──────────────────────────────────────
          if (_aktifMod == KameraModuType.ocr)
            CameraPreview(_controller!)
          else
            MobileScanner(
              controller: _qrController,
              onDetect: _qrKoduIsle,
            ),

          // ── Kılavuz kutu ─────────────────────────────────────────
          Center(
            child: Container(
              width: _aktifMod == KameraModuType.qr ? 220 : 300,
              height: _aktifMod == KameraModuType.qr ? 220 : 80,
              decoration: BoxDecoration(
                border: Border.all(
                  color: (_foundPlate || _qrBulustu)
                      ? Colors.greenAccent
                      : Colors.white70,
                  width: 2.5,
                ),
                borderRadius: BorderRadius.circular(
                    _aktifMod == KameraModuType.qr ? 16 : 10),
              ),
              child: (_foundPlate || _qrBulustu)
                  ? const Center(
                      child: Icon(Icons.check_circle_outline_rounded,
                          color: Colors.greenAccent, size: 48))
                  : null,
            ),
          ),

          // ── Yönlendirme metni ─────────────────────────────────────
          Positioned(
            top: MediaQuery.of(context).size.height / 2 -
                (_aktifMod == KameraModuType.qr ? 130 : 65),
            left: 0, right: 0,
            child: Center(
              child: Text(
                _aktifMod == KameraModuType.qr
                    ? "QR kodu kutuya hizalayın"
                    : "Plakayı kutuya hizalayın",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  shadows: [Shadow(blurRadius: 2, color: Colors.black)],
                ),
              ),
            ),
          ),

          // ── Üst mod seçici ────────────────────────────────────────
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            left: 0, right: 0,
            child: Center(
              child: GlassContainer(
                opacity: 0.3,
                borderRadius: 30,
                border: Border.all(color: Colors.white24),
                padding:
                    const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _modButonu("OCR — Plaka", KameraModuType.ocr),
                    const SizedBox(width: 4),
                    _modButonu("QR Kod", KameraModuType.qr),
                  ],
                ),
              ),
            ),
          ),

          // ── Alt kontrol paneli ────────────────────────────────────
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 90, left: 20, right: 20),
              child: GlassContainer(
                opacity: 0.3,
                borderRadius: 20,
                border: Border.all(color: Colors.white.withOpacity(0.3)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Bulunan değer göster
                      if (_foundPlate || _qrBulustu)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Text(
                            _foundPlateText.isNotEmpty
                                ? _foundPlateText
                                : "Okunuyor...",
                            style: const TextStyle(
                              color: Colors.greenAccent,
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2,
                            ),
                          ),
                        ),

                      // OCR zoom slider
                      if (_aktifMod == KameraModuType.ocr &&
                          !_foundPlate &&
                          _isZoomSupported)
                        Row(
                          children: [
                            const Icon(Icons.zoom_out,
                                color: Colors.white, size: 22),
                            Expanded(
                              child: SliderTheme(
                                data: const SliderThemeData(
                                  trackHeight: 4,
                                  thumbShape: RoundSliderThumbShape(
                                      enabledThumbRadius: 10),
                                  overlayShape: RoundSliderOverlayShape(
                                      overlayRadius: 16),
                                  activeTrackColor: Colors.amber,
                                  inactiveTrackColor: Colors.white30,
                                  thumbColor: Colors.white,
                                ),
                                child: Slider(
                                  value: _currentZoomLevel,
                                  min: _minAvailableZoom,
                                  max: math.min(_maxAvailableZoom, 5.0),
                                  onChanged: (value) {
                                    setState(() {
                                      _currentZoomLevel = value;
                                      _controller!.setZoomLevel(value);
                                    });
                                  },
                                ),
                              ),
                            ),
                            const Icon(Icons.zoom_in,
                                color: Colors.white, size: 22),
                          ],
                        ),

                      const SizedBox(height: 12),

                      // Kontrol butonları
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          if (_aktifMod == KameraModuType.ocr)
                            _circleBtn(
                              icon: _isFlashOn
                                  ? Icons.flash_on
                                  : Icons.flash_off,
                              color: _isFlashOn
                                  ? Colors.amber
                                  : Colors.white,
                              onTap: _toggleFlash,
                            ),
                          _circleBtn(
                            icon: Icons.close_rounded,
                            color: Colors.redAccent,
                            onTap: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          const BannerReklam(),
        ],
      ),
    );
  }

  Widget _modButonu(String etiket, KameraModuType mod) {
    final bool aktif = _aktifMod == mod;
    return GestureDetector(
      onTap: () => _modDegistir(mod),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        decoration: BoxDecoration(
          color:
              aktif ? Colors.white.withOpacity(0.25) : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Text(
          etiket,
          style: TextStyle(
            color: aktif ? Colors.white : Colors.white60,
            fontWeight:
                aktif ? FontWeight.w700 : FontWeight.normal,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget _circleBtn(
      {required IconData icon,
      required Color color,
      required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.black54,
          border: Border.all(color: Colors.white54, width: 2),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Icon(icon, color: color, size: 30),
        ),
      ),
    );
  }
}
