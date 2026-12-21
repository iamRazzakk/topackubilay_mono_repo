import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/data/models/service_category_model.dart';

import '../../helpers/fixtures.dart';

void main() {
  test('service_categories', () {
    final categories = (loadFixture('service_categories') as List).map((item) => ServiceCategoryModel.fromJson(asMap(item))).toList();
    expect(categories, hasLength(7));
    final plumbers = categories.first;
    expect(plumbers.id, '6b1ce60fc082ac8fe161fe58');
    expect(plumbers.name, 'Certified plumbers');
    expect(plumbers.startingRate, 65);
    expect(plumbers.icon, isNull);
    expect(plumbers.isActive, isTrue);
    expect(categories[1].startingRate, isNull);
    expect(categories.map((c) => c.name), containsAll(['Electricians', 'Boiler & heating', 'Carpentry']));
    expect(categories.every((c) => c.isActive), isTrue);
  });

  test('equality by id and isActive default', () {
    expect(const ServiceCategoryModel(id: 'a', name: 'X'), const ServiceCategoryModel(id: 'a', name: 'Y'));
    expect(const ServiceCategoryModel(id: 'a', name: 'X').hashCode, 'a'.hashCode);
    expect(ServiceCategoryModel.fromJson({'id': 'a', 'name': 'X'}).isActive, isTrue);
    expect(ServiceCategoryModel.fromJson({'id': 'a', 'name': 'X', 'isActive': false}).isActive, isFalse);
  });
}
