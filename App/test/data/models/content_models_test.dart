import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/data/models/content_models.dart';

import '../../helpers/fixtures.dart';

void main() {
  group('SiteContent', () {
    test('site_content_privacy and plainText', () {
      final content = SiteContent.fromJson(loadFixtureMap('site_content_privacy'));
      expect(content.content, '<p>Policy</p>');
      expect(content.updatedAt!.toUtc(), DateTime.parse('2026-12-12T06:14:30.013Z'));
      expect(content.plainText, 'Policy');
    });

    test('plainText converts tags, lists and entities', () {
      const content = SiteContent(
        content: '<h1>Title</h1><p>Line one<br/>Line two</p><ul><li>A</li><li class="x">B</li></ul>'
            '<p>Tom &amp; Jerry&nbsp;&lt;3&gt;</p><p></p><p></p>',
      );
      expect(content.plainText, 'Title\n\nLine one\nLine two\n\n• A\n\n• B\n\nTom & Jerry <3>');
    });
  });

  test('grants', () {
    final grants = (loadFixture('grants') as List).map((item) => GrantModel.fromJson(asMap(item))).toList();
    expect(grants, hasLength(1));
    final grant = grants.single;
    expect(grant.id, '6b1ce64557e4163d36abd157');
    expect(grant.title, 'Renopack – Heat Pump');
    expect(grant.amount, 3500);
    expect(grant.subtitle, 'Up to the subsidy');
    expect(grant.learnMoreUrl, 'https://example.com');
    expect(grant.category, 'brussels');
  });
}
