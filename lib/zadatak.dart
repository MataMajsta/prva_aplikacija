class Zadatak {
  final int id;
  final String naslov;
  final bool zavrsen;
  final DateTime? rok;

  const Zadatak({
    required this.id,
    required this.naslov,
    this.zavrsen = false,
    this.rok,
  });

  factory Zadatak.fromJson(Map<String, dynamic> json) => Zadatak(
    id: json['id'] as int,
    naslov: json['naslov'] as String,
    zavrsen: json['zavrsen'] as bool? ?? false,
    rok: json['rok'] == null ? null : DateTime.parse(json['rok'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'naslov': naslov,
    'zavrsen': zavrsen,
  };

  Zadatak kopiraj({
    String? naslov,
    bool? zavrsen,
    DateTime? rok,
    bool ukloniRok = false,
  }) => Zadatak(
    id: id,
    naslov: naslov ?? this.naslov,
    zavrsen: zavrsen ?? this.zavrsen,
    rok: ukloniRok ? null : (rok ?? this.rok),
  );
}
