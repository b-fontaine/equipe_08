// Mise en forme des chiffres de la disponibilité, à la française.

/// Taux en pourcentage à une décimale, avec une virgule (ex. : « 86,7 % »),
/// ou « non calculable » quand [taux] est nul.
String formaterTaux(double? taux) {
  if (taux == null) return 'non calculable';
  final pourcentage = (taux * 1000).round() / 10;
  return '${pourcentage.toStringAsFixed(1).replaceAll('.', ',')} %';
}

/// Durée en minutes entières (ex. : « 450 min »).
String formaterMinutes(Duration duree) => '${duree.inMinutes} min';
