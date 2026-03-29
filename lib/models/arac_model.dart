import 'package:isar/isar.dart';
import 'dart:typed_data'; // Uint8List için gerekli

part 'arac_model.g.dart';

@collection
class AracKayit {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String plaka;

  late String firma;
  String? varsayilanSebep;
  DateTime? sonGelisZamani;
  int? sonKm;
}

@collection
class GirisLog {
  Id id = Isar.autoIncrement;

  @Index()
  late String plaka;

  late String firma;
  late String sebep;

  @Index()
  late DateTime girisZamani;

  DateTime? cikisZamani;

  int? girisKm;
  int? cikisKm;

  bool icerideMi = true;
  bool ozelAracGorevi = false;

  // Düzeltildi: List<byte> yerine List<int> (Uint8List ile uyumlu)
  List<int>? fotoBytes;
}

@collection
class OzelPlaka {
  Id id = Isar.autoIncrement;
  @Index(unique: true, replace: true)
  late String plaka;
}