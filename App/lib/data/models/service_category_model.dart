import '../../core/network/api_response.dart';

class ServiceCategoryModel {
  const ServiceCategoryModel({required this.id, required this.name, this.startingRate, this.icon, this.isActive = true});

  factory ServiceCategoryModel.fromJson(JsonMap json) => ServiceCategoryModel(
        id: asString(json['id']),
        name: asString(json['name']),
        startingRate: asDoubleOrNull(json['startingRate']),
        icon: asStringOrNull(json['icon']),
        isActive: asBool(json['isActive'], true),
      );

  final String id;
  final String name;
  final double? startingRate;
  final String? icon;
  final bool isActive;

  @override
  bool operator ==(Object other) => other is ServiceCategoryModel && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
