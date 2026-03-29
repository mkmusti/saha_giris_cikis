import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class BannerReklam extends StatefulWidget {
  const BannerReklam({super.key});

  @override
  State<BannerReklam> createState() => _BannerReklamState();
}

class _BannerReklamState extends State<BannerReklam> {
  BannerAd? _bannerAd;
  bool _isLoaded = false;

  // SİZİN BANNER AD UNIT ID'NİZ
  // Test sırasında hata almamak için emülatörde test ID'si,
  // gerçek cihazda kendi ID'niz çalışır. Ancak yayınlarken bu ID kullanılır.
  final String _adUnitId = 'ca-app-pub-6890807918605748/7601446971';

  @override
  void initState() {
    super.initState();
    _loadAd();
  }

  void _loadAd() {
    _bannerAd = BannerAd(
      adUnitId: _adUnitId,
      request: const AdRequest(),
      size: AdSize.banner,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          debugPrint('$ad yüklendi.');
          setState(() {
            _isLoaded = true;
          });
        },
        onAdFailedToLoad: (ad, err) {
          debugPrint('Banner reklam yüklenemedi: $err');
          ad.dispose(); // Hata durumunda kaynağı serbest bırak
        },
      ),
    );
    _bannerAd!.load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Eğer reklam yüklendiyse göster, yüklenmediyse boşluk (SizedBox) göster.
    if (_isLoaded && _bannerAd != null) {
      return Align(
        alignment: Alignment.bottomCenter,
        child: SizedBox(
          width: _bannerAd!.size.width.toDouble(),
          height: _bannerAd!.size.height.toDouble(),
          child: AdWidget(ad: _bannerAd!),
        ),
      );
    }
    return const SizedBox.shrink(); // Reklam yoksa yer kaplama
  }
}