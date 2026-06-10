import 'package:doomsday_kit/models/resource_model.dart';

class ManifestModel {
  final String manifestVersion;
  final String platform;
  final DateTime lastUpdated;
  final List<ResourceModel> resources;

  ManifestModel({
    required this.manifestVersion,
    required this.platform,
    required this.lastUpdated,
    required this.resources,
  });

  factory ManifestModel.fromJson(Map<String, dynamic> json) {
    var list = json['resources'] as List;
    List<ResourceModel> resourceList =
        list.map((i) => ResourceModel.fromJson(i)).toList();

    return ManifestModel(
      manifestVersion: json['manifest_version'] ?? '2.0.0',
      platform: json['platform'] ?? 'mobile',
      lastUpdated: DateTime.parse(
          json['last_updated'] ?? DateTime.now().toIso8601String()),
      resources: resourceList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'manifest_version': manifestVersion,
      'platform': platform,
      'last_updated': lastUpdated.toIso8601String(),
      'resources': resources.map((e) => e.toJson()).toList(),
    };
  }
}
