import 'dart:ui'; // ImageFilter için
import 'package:flutter/material.dart';
import 'package:saha_giris_cikis/widgets/glass_container.dart'; // GlassContainer importu

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("Yardım ve Kılavuz", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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

          // 2. DEKORATİF BULANIK DAİRE
          Positioned(
            top: -50,
            right: -50,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.blueAccent.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),

          // 3. İÇERİK
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: GlassContainer(
                padding: const EdgeInsets.all(20),
                opacity: 0.2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle("Plaka Girişi Nasıl Yapılır?"),
                    const SizedBox(height: 10),
                    _buildStep("1", "Kamera ile Okut", "Ana sayfadaki yeşil butona basarak araç plakasını okutun. Okunan plaka otomatik olarak işleme alınır."),
                    const SizedBox(height: 15),
                    _buildStep("2", "Manuel Giriş", "Plaka alanına TR formatına uygun plakayı (Örn: 34 ABC 123) girip sağdaki oka tıklayın."),

                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Divider(color: Colors.white24),
                    ),

                    _buildSectionTitle("Özel Araç İşlemleri"),
                    const SizedBox(height: 10),
                    _buildStep("•", "KM Girişi", "Kilometre alanına isterseniz tam KM'yi (Örn: 125123), isterseniz sadece son 3 haneyi (Örn: 123) girebilirsiniz."),
                    const SizedBox(height: 15),
                    _buildStep("•", "Görevin Bitirilmesi", "İçerideki bir özel araca tekrar giriş yapıldığında, otomatik olarak Dönüş (Giriş) işlemi başlar."),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.cyanAccent),
    );
  }

  Widget _buildStep(String number, String title, String description) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Text(number, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 5),
              Text(description, style: const TextStyle(color: Colors.white70, height: 1.4)),
            ],
          ),
        ),
      ],
    );
  }
}