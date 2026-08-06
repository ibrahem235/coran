class Surah {
  final int number;
  final String nameArabic;
  final String nameFrench;
  final int totalAyahs;

  const Surah({
    required this.number,
    required this.nameArabic,
    required this.nameFrench,
    required this.totalAyahs,
  });

  /// Numéro affiché avec 3 chiffres, ex: 1 -> "001"
  String get paddedNumber => number.toString().padLeft(3, '0');

  /// Nom du fichier audio attendu, ex: "001.mp3"
  String get audioFileName => '$paddedNumber.mp3';

  /// Chemin complet dans les assets
  String get assetPath => 'assets/audio/$audioFileName';
}
