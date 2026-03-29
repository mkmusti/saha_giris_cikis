// lib/services/database_service.dart

import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/arac_model.dart';

class DatabaseService {
  late Future<Isar> db;

  DatabaseService() {
    db = openIsar();
  }

  Future<Isar> openIsar() async {
    if (Isar.instanceNames.isEmpty) {
      final dir = await getApplicationDocumentsDirectory();
      return await Isar.open(
        [GirisLogSchema, AracKayitSchema, OzelPlakaSchema],
        directory: dir.path,
        inspector: true,
      );
    }
    return Future.value(Isar.getInstance());
  }

  // ─── OzelPlaka CRUD ──────────────────────────────────────────────────

  Future<void> ozelPlakaEkle({
    required String plaka,
    required int baslangicKm,
    required String surucu,
  }) async {
    final isar = await db;
    final temizPlaka = plaka.replaceAll(' ', '').toUpperCase();
    final mevcutArac =
        await isar.aracKayits.filter().plakaEqualTo(temizPlaka).findFirst();

    await isar.writeTxn(() async {
      if (mevcutArac == null) {
        final yeniArac = AracKayit()
          ..plaka = temizPlaka
          ..varsayilanSebep = surucu
          ..sonKm = baslangicKm
          ..firma = "Özel Araç";
        await isar.aracKayits.put(yeniArac);
      } else {
        mevcutArac
          ..varsayilanSebep = surucu
          ..sonKm = baslangicKm;
        await isar.aracKayits.put(mevcutArac);
      }
      final ozelPlaka =
          await isar.ozelPlakas.filter().plakaEqualTo(temizPlaka).findFirst();
      if (ozelPlaka == null) {
        await isar.ozelPlakas.put(OzelPlaka()..plaka = temizPlaka);
      }
    });
  }

  Future<List<OzelPlaka>> tumOzelPlakalariGetir() async {
    final isar = await db;
    return await isar.ozelPlakas.where().findAll();
  }

  Future<void> ozelPlakaSil(String plaka) async {
    final isar = await db;
    await isar.writeTxn(() async {
      await isar.ozelPlakas.filter().plakaEqualTo(plaka).deleteAll();
    });
  }

  Future<bool> ozelAracMi(String plaka) async {
    final isar = await db;
    final temizPlaka = plaka.replaceAll(' ', '').toUpperCase();
    final count =
        await isar.ozelPlakas.filter().plakaEqualTo(temizPlaka).count();
    return count > 0;
  }

  Future<void> refreshOzelPlakalarListesi() async {}

  // ─── AracKayit ───────────────────────────────────────────────────────

  Future<AracKayit?> araciGetir(String plaka) async {
    final isar = await db;
    return await isar.aracKayits.filter().plakaEqualTo(plaka).findFirst();
  }

  Future<List<AracKayit>> tumAracKayitlariniGetir() async {
    final isar = await db;
    return await isar.aracKayits.where().findAll();
  }

  // ─── GirisLog — temel sorgular ───────────────────────────────────────

  Future<GirisLog?> sonAcikKaydiGetir(
      String plaka, bool ozelAracGorevi) async {
    final isar = await db;
    return await isar.girisLogs
        .filter()
        .plakaEqualTo(plaka)
        .and()
        .icerideMiEqualTo(true)
        .and()
        .ozelAracGoreviEqualTo(ozelAracGorevi)
        .sortByGirisZamaniDesc()
        .findFirst();
  }

  /// Tüm loglar (sıralı, filtresiz)
  Future<List<GirisLog>> tumGirisLoglariGetir() async {
    final isar = await db;
    return await isar.girisLogs.where().sortByGirisZamaniDesc().findAll();
  }

  // ─── YENİ: Filtreleme & Arama ────────────────────────────────────────

  /// Plaka, firma veya sürücü alanlarında metin araması yapar.
  Future<List<GirisLog>> logAra(String arananMetin) async {
    final isar = await db;
    final temiz = arananMetin.trim().toUpperCase();
    if (temiz.isEmpty) return tumGirisLoglariGetir();

    // Isar'ın contains filtresi büyük/küçük harf duyarlı olduğundan
    // her iki case'i de deneriz.
    final sonuclar = await isar.girisLogs
        .filter()
        .plakaContains(temiz, caseSensitive: false)
        .or()
        .firmaContains(arananMetin, caseSensitive: false)
        .or()
        .sebepContains(arananMetin, caseSensitive: false)
        .sortByGirisZamaniDesc()
        .findAll();

    return sonuclar;
  }

  /// Tarih aralığına göre filtreler.
  Future<List<GirisLog>> logTarihFiltrele({
    required DateTime baslangic,
    required DateTime bitis,
  }) async {
    final isar = await db;
    return await isar.girisLogs
        .filter()
        .girisZamaniBetween(baslangic, bitis)
        .sortByGirisZamaniDesc()
        .findAll();
  }

  /// Hem tarih filtresi hem de metin aramasını birleştirir.
  Future<List<GirisLog>> logFiltreli({
    DateTime? baslangic,
    DateTime? bitis,
    String? arananMetin,
  }) async {
    final isar = await db;

    // Tarih filtresi
    if (baslangic != null && bitis != null) {
      // Isar'da zincirleme filtre için where().filter() kullanımı:
      final sonuclar = await isar.girisLogs
          .filter()
          .girisZamaniBetween(baslangic, bitis)
          .sortByGirisZamaniDesc()
          .findAll();

      if (arananMetin != null && arananMetin.isNotEmpty) {
        final temiz = arananMetin.trim().toLowerCase();
        return sonuclar.where((log) {
          return log.plaka.toLowerCase().contains(temiz) ||
              log.firma.toLowerCase().contains(temiz) ||
              log.sebep.toLowerCase().contains(temiz);
        }).toList();
      }
      return sonuclar;
    }

    // Sadece metin araması
    if (arananMetin != null && arananMetin.isNotEmpty) {
      return logAra(arananMetin);
    }

    return tumGirisLoglariGetir();
  }

  /// Belirli bir plakaya ait tüm logları getirir (araç geçmiş sayfası için).
  Future<List<GirisLog>> plakaGecimiGetir(String plaka) async {
    final isar = await db;
    return await isar.girisLogs
        .filter()
        .plakaEqualTo(plaka)
        .sortByGirisZamaniDesc()
        .findAll();
  }

  // ─── YENİ: Bildirim servisi için sorgular ────────────────────────────

  /// X saatten fazla içeride olan araçları döndürür.
  Future<List<GirisLog>> uzunSureIcerideKalanlar(int saatEsigi) async {
    final isar = await db;
    final esikZaman =
        DateTime.now().subtract(Duration(hours: saatEsigi));

    return await isar.girisLogs
        .filter()
        .icerideMiEqualTo(true)
        .and()
        .girisZamaniLessThan(esikZaman) // esikZaman'dan ÖNCE giriş yapmış
        .findAll();
  }

  /// Bugünkü toplam giriş sayısını döndürür (günlük özet bildirimi için).
  Future<int> bugunGirisSayisi() async {
    final isar = await db;
    final bugunBaslangic =
        DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    final bugunBitis = bugunBaslangic.add(const Duration(days: 1));

    return await isar.girisLogs
        .filter()
        .girisZamaniBetween(bugunBaslangic, bugunBitis)
        .count();
  }

  // ─── İşlem metodları ─────────────────────────────────────────────────

  Future<void> kayitGirisYap({
    required String plaka,
    required String firma,
    required String sebep,
    int? girisKm,
    required bool ozelAracGorevi,
    List<int>? fotoBytes, // YENİ
  }) async {
    final isar = await db;
    await isar.writeTxn(() async {
      final newLog = GirisLog()
        ..plaka = plaka
        ..firma = firma
        ..sebep = sebep
        ..girisZamani = DateTime.now()
        ..girisKm = girisKm
        ..icerideMi = true
        ..ozelAracGorevi = ozelAracGorevi
        ..fotoBytes = fotoBytes;

      await isar.girisLogs.put(newLog);

      AracKayit? aracKayit =
          await isar.aracKayits.filter().plakaEqualTo(plaka).findFirst();
      if (aracKayit == null) {
        aracKayit = AracKayit()
          ..plaka = plaka
          ..firma = firma
          ..varsayilanSebep = sebep
          ..sonKm = girisKm
          ..sonGelisZamani = DateTime.now();
      } else {
        aracKayit
          ..firma = firma
          ..varsayilanSebep = sebep
          ..sonGelisZamani = DateTime.now();
        if (girisKm != null) aracKayit.sonKm = girisKm;
      }
      await isar.aracKayits.put(aracKayit);
    });
  }

  Future<void> kayitCikisYap({
    required String plaka,
    required String firma,
    required String sebep,
    int? cikisKm,
    List<int>? fotoBytes, // YENİ
  }) async {
    final isar = await db;
    await isar.writeTxn(() async {
      final aktifLog = await isar.girisLogs
          .filter()
          .plakaEqualTo(plaka)
          .and()
          .icerideMiEqualTo(true)
          .sortByGirisZamaniDesc()
          .findFirst();

      if (aktifLog != null) {
        aktifLog
          ..cikisZamani = DateTime.now()
          ..cikisKm = cikisKm
          ..icerideMi = false
          ..firma = firma
          ..sebep = sebep;

        if (fotoBytes != null) aktifLog.fotoBytes = fotoBytes;

        await isar.girisLogs.put(aktifLog);

        if (aktifLog.ozelAracGorevi && cikisKm != null) {
          AracKayit? aracKayit =
              await isar.aracKayits.filter().plakaEqualTo(plaka).findFirst();
          if (aracKayit != null) {
            aracKayit.sonKm = cikisKm;
            await isar.aracKayits.put(aracKayit);
          }
        }
      }
    });
  }

  Future<void> kayitGuncelle(GirisLog log) async {
    final isar = await db;
    await isar.writeTxn(() async {
      await isar.girisLogs.put(log);
    });
  }

  Future<void> kayitSil(int id) async {
    final isar = await db;
    await isar.writeTxn(() async {
      await isar.girisLogs.delete(id);
    });
  }
}
