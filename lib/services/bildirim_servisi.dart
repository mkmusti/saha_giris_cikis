// lib/services/bildirim_servisi.dart

import 'package:flutter/material.dart' show Color;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;
import 'database_service.dart';

class BildirimServisi {
  BildirimServisi._();
  static final BildirimServisi instance = BildirimServisi._();

  final FlutterLocalNotificationsPlugin _plugin =
  FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  static const String _kanalIdUyari = 'uzun_sure_uyari';
  static const String _kanalAdUyari = 'Uzun Süre İçeride Uyarısı';
  static const String _kanalIdOzet = 'gunluk_ozet';
  static const String _kanalAdOzet = 'Günlük Özet';

  Future<void> initialize() async {
    if (_initialized) return;

    tz_data.initializeTimeZones();
    // Türkiye timezone'unu varsayılan olarak ayarla
    tz.setLocalLocation(tz.getLocation('Europe/Istanbul'));

    const androidSettings =
    AndroidInitializationSettings('@mipmap/launcher_icon');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    await _plugin.initialize(
      const InitializationSettings(android: androidSettings, iOS: iosSettings),
    );
    _initialized = true;
  }

  Future<void> uzunSureKontrolEt(
      DatabaseService dbService, {
        int saatEsigi = 4,
      }) async {
    await initialize();

    final uzunSuredekiler =
    await dbService.uzunSureIcerideKalanlar(saatEsigi);
    if (uzunSuredekiler.isEmpty) return;

    final plakalar = uzunSuredekiler.map((l) => l.plaka).toSet().toList();

    final baslik = plakalar.length == 1
        ? '${plakalar.first} — Araç Hâlâ İçeride'
        : '${plakalar.length} araç $saatEsigi+ saattir içeride';

    final govde = plakalar.length == 1
        ? '${plakalar.first} aracının çıkışı $saatEsigi saatten uzun süredir kaydedilmedi.'
        : plakalar.join(', ');

    await _plugin.show(
      1001,
      baslik,
      govde,
      NotificationDetails(
        android: AndroidNotificationDetails(
          _kanalIdUyari,
          _kanalAdUyari,
          channelDescription: 'Uzun süredir içeride kalan araçlar için uyarı',
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/launcher_icon',
          color: const Color(0xFFFFB347),
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
    );
  }

  Future<void> gunlukOzetAyarla({int saat = 18, int dakika = 0}) async {
    await initialize();
    await _plugin.cancel(2001);

    final simdi = tz.TZDateTime.now(tz.local);
    var hedef = tz.TZDateTime(
        tz.local, simdi.year, simdi.month, simdi.day, saat, dakika);
    if (hedef.isBefore(simdi)) hedef = hedef.add(const Duration(days: 1));

    await _plugin.zonedSchedule(
      2001,
      'Günlük Operasyon Özeti',
      'Bugünün giriş/çıkış özetini görmek için dokunun.',
      hedef,
      NotificationDetails(
        android: AndroidNotificationDetails(
          _kanalIdOzet,
          _kanalAdOzet,
          channelDescription: 'Her gün belirlenen saatte özet bildirim',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
          icon: '@mipmap/launcher_icon',
        ),
        iOS: const DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
      UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  Future<void> gunlukOzetIptal() async {
    await initialize();
    await _plugin.cancel(2001);
  }

  Future<void> testBildirimiGonder() async {
    await initialize();
    await _plugin.show(
      9999,
      'Bildirimler Aktif',
      'Saha Takip bildirimleri başarıyla çalışıyor.',
      NotificationDetails(
        android: AndroidNotificationDetails(
          _kanalIdUyari,
          _kanalAdUyari,
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
          icon: '@mipmap/launcher_icon',
        ),
        iOS: const DarwinNotificationDetails(),
      ),
    );
  }
}