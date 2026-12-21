import '../../core/network/api_response.dart';

/// `{ id, name }` reference (categories etc.).
class NamedRef {
  const NamedRef({required this.id, required this.name});

  factory NamedRef.fromJson(Object? json) {
    final map = asMap(json);
    return NamedRef(id: asString(map['id']), name: asString(map['name']));
  }

  final String id;
  final String name;

  JsonMap toJson() => {'id': id, 'name': name};

  @override
  bool operator ==(Object other) => other is NamedRef && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

/// A party on a job / conversation: `{ type, id, name, ... }`.
class PartyRef {
  const PartyRef({required this.id, required this.name, this.type, this.profession, this.avatar, this.isOnline = false});

  factory PartyRef.fromJson(Object? json) {
    final map = asMap(json);
    return PartyRef(
      id: asString(map['id']),
      name: asString(map['name'], 'Unknown'),
      type: asStringOrNull(map['type']),
      profession: asStringOrNull(map['profession']),
      avatar: asStringOrNull(map['avatar']),
      isOnline: asBool(map['isOnline']),
    );
  }

  final String id;
  final String name;

  /// customer / technician / company.
  final String? type;
  final String? profession;
  final String? avatar;
  final bool isOnline;
}
