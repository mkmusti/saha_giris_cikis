// lib/utils/plate_validator.dart

class PlateValidator {
  static bool isValidTurkishPlate(String plate) {
    // Boşlukları temizle ve büyük harfe çevir
    String cleanPlate = plate.replaceAll(RegExp(r'\s+'), '').toUpperCase();

    // Temel uzunluk kontrolü
    if (cleanPlate.length < 5 || cleanPlate.length > 8) {
      return false;
    }

    // Sadece harf ve rakam kontrolü
    if (!RegExp(r'^[0-9A-Z]+$').hasMatch(cleanPlate)) {
      return false;
    }

    // Türkiye plaka formatı regex'leri - daha esnek
    final patterns = [
      RegExp(r'^(0[1-9]|[1-7][0-9]|8[0-1])([A-Z]{1,3})(\d{2,4})$'), // Standart: 34ABC123
      RegExp(r'^([A-Z]{1,3})(\d{2,4})$'), // İl kodu olmadan: ABC123
      RegExp(r'^(0[1-9]|[1-7][0-9]|8[0-1])([A-Z]{1,3})$'), // Son rakamlar olmadan: 34ABC
    ];

    for (final pattern in patterns) {
      if (pattern.hasMatch(cleanPlate)) {
        return true;
      }
    }

    return false;
  }

  // OCR ile bulunan plakaları normalize etmek için yardımcı metod
  static String normalizePlate(String plate) {
    String cleanPlate = plate.replaceAll(RegExp(r'\s+'), '').toUpperCase();

    // Eksik parçaları tamamlamaya çalış
    if (cleanPlate.length >= 5 && cleanPlate.length <= 6) {
      // Örnek: "ABC123" -> "34ABC123" gibi varsayılan il kodu ekle
      // Bu kısmı ihtiyaca göre özelleştirebilirsiniz
      if (RegExp(r'^[A-Z]{1,3}\d{2,4}$').hasMatch(cleanPlate)) {
        // Varsayılan il kodu olarak 34 (İstanbul) kullanabilirsiniz
        // return "34$cleanPlate";
      }
    }

    return cleanPlate;
  }
}