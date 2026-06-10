class ResourceModel {
  final String id;
  final String name;
  final String category;
  final int priority;
  final String type;
  final String version;
  final int sizeMb;
  final String url;
  final String sha256;
  final String description;
  final bool required;

  ResourceModel({
    required this.id,
    required this.name,
    required this.category,
    required this.priority,
    required this.type,
    required this.version,
    required this.sizeMb,
    required this.url,
    required this.sha256,
    required this.description,
    required this.required,
  });

  factory ResourceModel.fromJson(Map<String, dynamic> json) {
    return ResourceModel(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      priority: json['priority'],
      type: json['type'],
      version: json['version'],
      sizeMb: json['size_mb'],
      url: json['url'],
      sha256: json['sha256'],
      description: json['description'],
      required: json['required'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'priority': priority,
      'type': type,
      'version': version,
      'size_mb': sizeMb,
      'url': url,
      'sha256': sha256,
      'description': description,
      'required': required,
    };
  }
}
