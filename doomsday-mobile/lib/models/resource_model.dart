class ResourceModel {
  final String id;
  final String name;
  final String category;
  final int priority;
  final String type;
  final String version;
  final int sizeMb;
  final String? url;
  final String? fdroidId;
  final String? playstoreId;
  final String sha256;
  final String description;
  final bool isRequired;
  final bool installPrompt;
  final String license;
  final String platform;

  ResourceModel({
    required this.id,
    required this.name,
    required this.category,
    required this.priority,
    required this.type,
    required this.version,
    required this.sizeMb,
    this.url,
    this.fdroidId,
    this.playstoreId,
    required this.sha256,
    required this.description,
    required this.isRequired,
    required this.installPrompt,
    required this.license,
    required this.platform,
  });

  factory ResourceModel.fromJson(Map<String, dynamic> json) {
    return ResourceModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      category: json['category'] ?? '',
      priority: json['priority'] ?? 0,
      type: json['type'] ?? '',
      version: json['version'] ?? '',
      sizeMb: json['size_mb'] ?? 0,
      url: json['url'],
      fdroidId: json['fdroid_id'],
      playstoreId: json['playstore_id'],
      sha256: json['sha256'] ?? '',
      description: json['description'] ?? '',
      isRequired: json['required'] ?? false,
      installPrompt: json['install_prompt'] ?? false,
      license: json['license'] ?? '',
      platform: json['platform'] ?? 'mobile',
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
      'fdroid_id': fdroidId,
      'playstore_id': playstoreId,
      'sha256': sha256,
      'description': description,
      'required': isRequired,
      'install_prompt': installPrompt,
      'license': license,
      'platform': platform,
    };
  }
}
