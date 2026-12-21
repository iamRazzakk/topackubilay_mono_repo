import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/data/repositories/profile_repository.dart';

import 'repo_harness.dart';

void main() {
  late RepoHarness h;
  late ProfileRepository repo;

  setUp(() {
    h = RepoHarness();
    repo = ProfileRepository(h.api);
  });

  test('fetch parses the user', () async {
    final fixture = h.reply('profile_user') as Map;

    final user = await repo.fetch();

    expectRequest(h.last, method: 'GET', path: '/profile');
    expect(user.id, fixture['id']);
    expect(user.name, fixture['name']);
    expect(user.email, fixture['email']);
    expect(user.phone, fixture['phone']);
  });

  test('update patches every given field', () async {
    final fixture = h.reply('profile_user') as Map;

    final user = await repo.update(
      name: 'Claire',
      phone: '+32',
      bio: 'Hi',
      address: 'Rue 1',
      language: 'nl',
      biometricEnabled: true,
      avatarKey: 'avatar/k.png',
    );

    expectRequest(h.last, method: 'PATCH', path: '/profile', body: {
      'name': 'Claire',
      'phone': '+32',
      'bio': 'Hi',
      'address': 'Rue 1',
      'language': 'nl',
      'biometricEnabled': true,
      'avatarKey': 'avatar/k.png',
    });
    expect(user.id, fixture['id']);
  });

  test('update sends only changed fields', () async {
    h.reply('profile_user');

    await repo.update(name: 'Claire');

    expectRequest(h.last, method: 'PATCH', path: '/profile', body: {'name': 'Claire'});
  });

  test('update with removeAvatar sends avatarKey null', () async {
    h.reply('profile_user');

    await repo.update(removeAvatar: true);

    expectRequest(h.last, method: 'PATCH', path: '/profile', body: {'avatarKey': null});
  });

  test('deleteAccount sends DELETE /profile', () async {
    h.data = null;

    await repo.deleteAccount();

    expectRequest(h.last, method: 'DELETE', path: '/profile');
  });
}
