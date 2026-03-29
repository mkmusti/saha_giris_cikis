import 'dart:ui'; // ImageFilter için
import 'package:flutter/material.dart';
import 'package:saha_giris_cikis/widgets/glass_container.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});
  final String appVersion = "1.0.1";
  final int buildNumber = 42;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("Hakkında", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        flexibleSpace: ClipRRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(color: Colors.black.withOpacity(0.2)),
          ),
        ),
      ),
      body: Stack(
        children: [
          // 1. ARKA PLAN
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
              ),
            ),
          ),

          // 2. İÇERİK
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: GlassContainer(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
                opacity: 0.2,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10)],
                      ),
                      child: const Icon(Icons.directions_car_filled, size: 80, color: Colors.cyanAccent),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Saha Operasyon Takip Sistemi",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Versiyon: $appVersion (Yapı $buildNumber)",
                      style: const TextStyle(fontSize: 16, color: Colors.white54),
                    ),
                    const SizedBox(height: 40),

                    TextButton(
                      onPressed: () {
                        showAboutDialog(
                          context: context,
                          applicationName: "Saha Operasyon Takip",
                          applicationVersion: appVersion,
                          applicationIcon: const Icon(Icons.info, color: Colors.blue),
                          children: <Widget>[
                            const Padding(
                              padding: EdgeInsets.only(top: 15),
                              child: Text('Bu uygulama, saha araçlarının ve ziyaretçilerin tesis giriş/çıkış ve kilometre takibini yapmak amacıyla geliştirilmiştir.'),
                            ),
                          ],
                        );
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.cyanAccent,
                      ),
                      child: const Text("Lisans Bilgileri", style: TextStyle(fontSize: 16, decoration: TextDecoration.underline)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}