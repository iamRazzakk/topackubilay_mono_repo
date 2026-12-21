import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/data/models/artisan_models.dart';

import '../../helpers/fixtures.dart';

void main() {
  test('artisans_page: technicians and company, categories, rating, distance', () {
    final page = Paginated.fromJson(loadFixtureMap('artisans_page'), ArtisanModel.fromJson);
    expect(page.items, hasLength(3));
    expect(page.limit, 5);
    expect(page.total, 3);

    final first = page.items[0];
    expect(first.id, '6b1ce64957e4163d36abd15d');
    expect(first.type, 'technician');
    expect(first.name, 'Tom Technician');
    expect(first.categories, isEmpty);
    expect(first.categoryLabel, 'Technician');
    expect(first.rating.average, 5);
    expect(first.rating.count, 1);
    expect(first.priceFrom, 65);
    expect(first.isVerified, isTrue);
    expect(first.completedJobs, 1);
    expect(first.distanceKm, 0.4);

    final second = page.items[1];
    expect(second.id, '6b1d088657e4163d36abd199');
    expect(second.categories.single.id, '6b1ce60fc082ac8fe161fe58');
    expect(second.categoryLabel, 'Certified plumbers');
    expect(second.completedJobs, 0);

    final company = page.items[2];
    expect(company.id, '6b1ce64657e4163d36abd158');
    expect(company.type, 'company');
    expect(company.name, 'BELPRO mxk0s9n1');
    expect(company.categoryLabel, 'Company');
  });

  test('ArtisanModel reads logo and projectsCompleted fallbacks', () {
    final artisan = ArtisanModel.fromJson({'id': 'c', 'type': 'company', 'name': 'X', 'logo': 'http://logo', 'projectsCompleted': 7});
    expect(artisan.avatar, 'http://logo');
    expect(artisan.completedJobs, 7);
    expect(ArtisanModel.fromJson({'id': 'x'}).type, 'technician');
  });

  test('artisan_detail_technician: detail and services', () {
    final detail = ArtisanDetail.fromJson(loadFixtureMap('artisan_detail_technician'));
    expect(detail.id, '6b1d088657e4163d36abd199');
    expect(detail.type, 'technician');
    expect(detail.name, 'Tom Technician');
    expect(detail.email, 'fx.tech.mxk605wf@example.com');
    expect(detail.category, 'Certified plumbers');
    expect(detail.categories.single.name, 'Certified plumbers');
    expect(detail.rating.average, 0);
    expect(detail.priceFrom, 65);
    expect(detail.isVerified, isTrue);
    expect(detail.openHour, '08:00');
    expect(detail.closeHour, '18:00');
    expect(detail.dispatchZoneKm, 30);
    expect(detail.inQueue, 0);
    expect(detail.projectsCompleted, 0);
    expect(detail.services, hasLength(2));
    expect(detail.services[0].id, '6b1d088657e4163d36abd19c');
    expect(detail.services[0].name, 'Plumbing');
    expect(detail.services[0].price, 65);
    expect(detail.services[0].isEmergency, isFalse);
    expect(detail.services[1].price, 165);
    expect(detail.services[1].level, 'emergency');
    expect(detail.services[1].isEmergency, isTrue);
  });

  test('artisan_projects_page: completed project', () {
    final page = Paginated.fromJson(loadFixtureMap('artisan_projects_page'), ArtisanProject.fromJson);
    expect(page.items, hasLength(1));
    final project = page.items.single;
    expect(project.id, '6b1d088757e4163d36abd1ac');
    expect(project.title, 'Water tank inspection & seal');
    expect(project.description, 'Inspection and resealing');
    expect(project.startedAt!.toUtc(), DateTime.parse('2026-12-12T08:40:40.817Z'));
    expect(project.completedAt!.toUtc(), DateTime.parse('2026-12-12T08:40:40.890Z'));
    expect(project.status, 'COMPLETED');
    expect(project.photos, isEmpty);
    expect(project.rating, 5);
    expect(project.review, 'Fast and professional');
  });
}
