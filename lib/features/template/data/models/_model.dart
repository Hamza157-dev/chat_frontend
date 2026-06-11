class TemplateModel {
  final String id;

  const TemplateModel({required this.id});

  factory TemplateModel.fromJson(Map<String, dynamic> json) {
    return TemplateModel(id: json['id'] as String? ?? '');
  }
}
