// lib/screens/arac_gecmis_sayfasi.dart

import 'dart:ui';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/database_service.dart';
import '../models/arac_model.dart';
import 'islem_sayfasi.dart';

class AracGecmisSayfasi extends StatefulWidget {
  final String plaka;

  const AracGecmisSayfasi({super.key, required this.plaka});

  @override
  State<AracGecmisSayfasi> createState() => _AracGecmisSayfasiState();
}

class _AracGecmisSayfasiState extends State<AracGecmisSayfasi> {
  final DatabaseService _dbService = DatabaseService();
  late Future<List<GirisLog>> _loglarFuture;
  late Future<AracKayit?> _aracFuture;

  @override
  void initState() {
    super.initState();
    _yukle();
  }

  void _yukle() {
    setState(() {
      _loglarFuture = _dbService.plakaGecimiGetir(widget.plaka);
      _aracFuture = _dbService.araciGetir(widget.plaka);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(),
      body: Stack(
        children: [
          // Arka plan
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0D1B2A), Color(0xFF1B2838), Color(0xFF0A3D62)],
              ),
            ),
          ),
          Positioned(
            top: -80, right: -60,
            child: _blurBlob(200, Colors.blue.withOpacity(0.12)),
          ),

          SafeArea(
            child: Column(
              children: [
                _buildAracBilgiKart(),
                Expanded(child: _buildLogListesi()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Text(
        widget.plaka,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w800,
          fontSize: 20,
          letterSpacing: 2,
        ),
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.white),
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(color: Colors.black.withOpacity(0.22)),
        ),
      ),
      actions: [
        // Yeni işlem başlatma butonu
        GestureDetector(
          onTap: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => IslemSayfasi(plaka: widget.plaka),
              ),
            );
            _yukle();
          },
          child: Container(
            margin: const EdgeInsets.only(right: 14),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.cyanAccent.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.cyanAccent.withOpacity(0.4)),
            ),
            child: const Row(
              children: [
                Icon(Icons.add_rounded, color: Colors.cyanAccent, size: 16),
                SizedBox(width: 4),
                Text(
                  "İşlem",
                  style: TextStyle(
                    color: Colors.cyanAccent,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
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

  Widget _buildAracBilgiKart() {
    return FutureBuilder<AracKayit?>(
      future: _aracFuture,
      builder: (context, snapshot) {
        final arac = snapshot.data;
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withOpacity(0.15)),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.cyanAccent.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.cyanAccent.withOpacity(0.3)),
                      ),
                      child: const Icon(Icons.directions_car_rounded,
                          color: Colors.cyanAccent, size: 28),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.plaka,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 18,
                              letterSpacing: 2,
                            ),
                          ),
                          if (arac != null) ...[
                            const SizedBox(height: 4),
                            Text(
                              "${arac.firma}  •  ${arac.varsayilanSebep ?? '—'}",
                              style: TextStyle(
                                  color: Colors.white.withOpacity(0.55),
                                  fontSize: 12),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (arac?.sonKm != null)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "${arac!.sonKm}",
                            style: const TextStyle(
                              color: Colors.cyanAccent,
                              fontWeight: FontWeight.w800,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            "son km",
                            style: TextStyle(
                                color: Colors.white.withOpacity(0.4),
                                fontSize: 11),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLogListesi() {
    return FutureBuilder<List<GirisLog>>(
      future: _loglarFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
              child: CircularProgressIndicator(color: Colors.cyanAccent));
        }

        final loglar = snapshot.data ?? [];

        if (loglar.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.history_rounded,
                    size: 52, color: Colors.white.withOpacity(0.18)),
                const SizedBox(height: 12),
                Text(
                  "Bu araç için kayıt bulunamadı",
                  style: TextStyle(
                      color: Colors.white.withOpacity(0.35), fontSize: 14),
                ),
              ],
            ),
          );
        }

        // İstatistik özeti
        final toplamKm = loglar.fold<int>(0, (sum, log) {
          if (log.girisKm != null && log.cikisKm != null) {
            return sum + (log.cikisKm! - log.girisKm!).abs();
          }
          return sum;
        });
        final tamamlanan = loglar.where((l) => !l.icerideMi).length;

        return Column(
          children: [
            // İstatistik satırı
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Row(
                children: [
                  _statChip(
                      Icons.receipt_long_rounded, "${loglar.length}", "toplam"),
                  const SizedBox(width: 8),
                  _statChip(Icons.check_circle_outline_rounded, "$tamamlanan",
                      "tamamlandı"),
                  const SizedBox(width: 8),
                  if (toplamKm > 0)
                    _statChip(Icons.speed_rounded, "$toplamKm km", "toplam"),
                ],
              ),
            ),

            // Log listesi
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
                itemCount: loglar.length,
                itemBuilder: (context, index) =>
                    _buildLogKart(loglar[index], index),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _statChip(IconData icon, String deger, String etiket) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.07),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: Colors.cyanAccent.withOpacity(0.8)),
          const SizedBox(width: 5),
          Text(deger,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 12)),
          const SizedBox(width: 3),
          Text(etiket,
              style: TextStyle(
                  color: Colors.white.withOpacity(0.4), fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildLogKart(GirisLog log, int index) {
    final bool icerde = log.icerideMi;
    final Color accent =
        icerde ? const Color(0xFFFFB347) : const Color(0xFF6BCB77);

    // KM hesabı
    int? katEdilenKm;
    if (log.girisKm != null && log.cikisKm != null && log.ozelAracGorevi) {
      katEdilenKm = (log.cikisKm! - log.girisKm!).abs();
    }

    // Süre hesabı
    String? sure;
    if (log.cikisZamani != null) {
      final fark = log.cikisZamani!.difference(log.girisZamani);
      if (fark.inHours > 0) {
        sure = "${fark.inHours}s ${fark.inMinutes.remainder(60)}dk";
      } else {
        sure = "${fark.inMinutes}dk";
      }
    }

    return GestureDetector(
      onLongPress: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                IslemSayfasi(plaka: log.plaka, duzenlenecekLog: log),
          ),
        );
        _yukle();
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          color: (icerde ? Colors.orange : Colors.green).withOpacity(0.06),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: accent.withOpacity(0.25)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Üst satır: durum + zaman
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: accent.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: accent.withOpacity(0.4)),
                        ),
                        child: Text(
                          icerde
                              ? (log.ozelAracGorevi ? "GÖREVDE" : "İÇERİDE")
                              : (log.ozelAracGorevi ? "GÖREV TAMAM" : "ÇIKTI"),
                          style: TextStyle(
                            color: accent,
                            fontWeight: FontWeight.w700,
                            fontSize: 10,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        DateFormat('dd.MM.yyyy HH:mm')
                            .format(log.girisZamani),
                        style: TextStyle(
                            color: Colors.white.withOpacity(0.45),
                            fontSize: 11),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Firma / sürücü
                  Row(
                    children: [
                      Icon(Icons.business_rounded,
                          size: 13,
                          color: Colors.white.withOpacity(0.4)),
                      const SizedBox(width: 5),
                      Text(
                        log.firma,
                        style: TextStyle(
                            color: Colors.white.withOpacity(0.75),
                            fontSize: 13),
                      ),
                      const SizedBox(width: 10),
                      Icon(Icons.person_rounded,
                          size: 13,
                          color: Colors.white.withOpacity(0.4)),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          log.sebep,
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.75),
                              fontSize: 13),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),

                  // Çıkış + KM + Süre (varsa)
                  if (log.cikisZamani != null || katEdilenKm != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Row(
                        children: [
                          if (log.cikisZamani != null) ...[
                            Icon(Icons.logout_rounded,
                                size: 12,
                                color: Colors.white.withOpacity(0.3)),
                            const SizedBox(width: 4),
                            Text(
                              DateFormat('HH:mm').format(log.cikisZamani!),
                              style: TextStyle(
                                  color: Colors.white.withOpacity(0.4),
                                  fontSize: 11),
                            ),
                          ],
                          if (sure != null) ...[
                            const SizedBox(width: 10),
                            Icon(Icons.timer_outlined,
                                size: 12,
                                color: Colors.white.withOpacity(0.3)),
                            const SizedBox(width: 4),
                            Text(
                              sure,
                              style: TextStyle(
                                  color: Colors.white.withOpacity(0.4),
                                  fontSize: 11),
                            ),
                          ],
                          const Spacer(),
                          if (katEdilenKm != null)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.blue.withOpacity(0.18),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                    color: Colors.lightBlueAccent
                                        .withOpacity(0.35)),
                              ),
                              child: Text(
                                "$katEdilenKm km",
                                style: const TextStyle(
                                  color: Colors.lightBlueAccent,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                  // Fotoğraf küçük önizleme (varsa)
                  if (log.fotoBytes != null && log.fotoBytes!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: GestureDetector(
                        onTap: () => _fotoBuyut(context, log.fotoBytes!),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.memory(
                            Uint8List.fromList(log.fotoBytes!),
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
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

  void _fotoBuyut(BuildContext context, List<int> bytes) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.memory(Uint8List.fromList(bytes)),
        ),
      ),
    );
  }
}
