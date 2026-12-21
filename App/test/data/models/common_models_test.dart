import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/data/models/common_models.dart';

import '../../helpers/fixtures.dart';

void main() {
  test('NamedRef from asset category, toJson and equality by id', () {
    final ref = NamedRef.fromJson(loadFixtureMap('asset')['category']);
    expect(ref.id, '6b1ce60fc082ac8fe161fe58');
    expect(ref.name, 'Certified plumbers');
    expect(ref.toJson(), {'id': '6b1ce60fc082ac8fe161fe58', 'name': 'Certified plumbers'});
    expect(ref, const NamedRef(id: '6b1ce60fc082ac8fe161fe58', name: 'other'));
    expect(ref.hashCode, '6b1ce60fc082ac8fe161fe58'.hashCode);
    expect(ref == const NamedRef(id: 'x', name: 'Certified plumbers'), isFalse);
  });

  test('PartyRef from conversation counterpart and defaults', () {
    final counterpart = loadFixtureMap('conversations_page_customer')['items'][0]['counterpart'];
    final party = PartyRef.fromJson(counterpart);
    expect(party.id, '6b1d088657e4163d36abd199');
    expect(party.name, 'Tom Technician');
    expect(party.type, 'technician');
    expect(party.profession, 'Certified plumbers');
    expect(party.avatar, isNull);
    expect(party.isOnline, isFalse);

    final empty = PartyRef.fromJson(null);
    expect(empty.id, '');
    expect(empty.name, 'Unknown');
    expect(empty.type, isNull);
  });
}
