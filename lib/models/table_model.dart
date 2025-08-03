class TableModel {
  final String id;
  final String title;
  final String description;

  TableModel({
    required this.id,
    required this.title,
    required this.description,
  });

  factory TableModel.fromMap(Map<String, dynamic> map) {
    return TableModel(
      id: map['id'],
      title: map['title'],
      description: map['description'],
    );
  }
}
