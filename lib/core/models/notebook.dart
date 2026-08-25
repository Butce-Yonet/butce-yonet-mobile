class Notebook {
  final int id;
  final String name;
  final DateTime termStart;
  final DateTime termEnd;

  const Notebook({required this.id, required this.name, required this.termStart, required this.termEnd});

  factory Notebook.fromJson(Map<String, dynamic> json) {
    return Notebook(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      termStart: DateTime.parse(json['termStart'] as String),
      termEnd: DateTime.parse(json['termEnd'] as String),
    );
  }
}
