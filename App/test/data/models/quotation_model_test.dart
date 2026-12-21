import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/data/models/quotation_model.dart';

import '../../helpers/fixtures.dart';

void main() {
  group('QuotationModel', () {
    test('quotations_page: all amounts and refs', () {
      final page = Paginated.fromJson(loadFixtureMap('quotations_page'), QuotationModel.fromJson);
      expect(page.items, hasLength(1));
      final quotation = page.items.single;
      expect(quotation.id, '6b1d088757e4163d36abd1a9');
      expect(quotation.title, 'Water tank inspection & seal');
      expect(quotation.description, 'Inspection and resealing');
      expect(quotation.laborHours, 4);
      expect(quotation.hourlyRate, 65);
      expect(quotation.laborTotal, 260);
      expect(quotation.partsPrice, 80);
      expect(quotation.materialCost, 120);
      expect(quotation.vatRate, 6);
      expect(quotation.subtotal, 460);
      expect(quotation.vatAmount, 27.6);
      expect(quotation.total, 487.6);
      expect(quotation.currency, 'EUR');
      expect(quotation.status, 'sent');
      expect(quotation.conversationId, '6b1d088757e4163d36abd1a4');
      expect(quotation.assetId, '6b1d088757e4163d36abd1a3');
      expect(quotation.customerId, '6b1d088557e4163d36abd198');
      expect(quotation.jobId, isNull);
      expect(quotation.provider!.id, '6b1d088657e4163d36abd199');
      expect(quotation.provider!.name, 'Tom Technician');
      expect(quotation.provider!.type, 'technician');
      expect(quotation.createdAt!.toUtc(), DateTime.parse('2026-12-12T08:40:39.522Z'));
      expect(quotation.isOpen, isTrue);
      expect(quotation.isAccepted, isFalse);
      expect(quotation.statusLabel, 'Awaiting decision');
    });

    test('statusLabel and defaults', () {
      QuotationModel withStatus(String status) => QuotationModel(id: 'q', title: 'Q', status: status, total: 0);
      expect(withStatus('accepted').statusLabel, 'Accepted');
      expect(withStatus('accepted').isAccepted, isTrue);
      expect(withStatus('accepted').isOpen, isFalse);
      expect(withStatus('declined').statusLabel, 'Declined');
      expect(withStatus('withdrawn').statusLabel, 'Withdrawn');
      expect(withStatus('other').statusLabel, 'other');

      final defaults = QuotationModel.fromJson({'id': 'q'});
      expect(defaults.title, 'Quotation');
      expect(defaults.status, 'sent');
      expect(defaults.vatRate, 21);
      expect(defaults.currency, 'EUR');
      expect(defaults.provider, isNull);
    });
  });

  group('QuotationDraft', () {
    test('totals match the backend quotation fixture', () {
      const draft = QuotationDraft(laborHours: 4, hourlyRate: 65, partsPrice: 80, materialCost: 120, vatRate: 6);
      final fixture = QuotationModel.fromJson(loadFixtureMap('message_with_quotation')['quotation'] as Map<String, dynamic>);
      expect(draft.laborTotal, fixture.laborTotal);
      expect(draft.subtotal, fixture.subtotal);
      expect(draft.vatAmount, closeTo(fixture.vatAmount, 1e-9));
      expect(draft.total, closeTo(fixture.total, 1e-9));
    });

    test('21% VAT totals', () {
      const draft = QuotationDraft(laborHours: 2, hourlyRate: 50, vatRate: 21);
      expect(draft.laborTotal, 100);
      expect(draft.subtotal, 100);
      expect(draft.vatAmount, 21);
      expect(draft.total, 121);
    });

    test('toJson omits empty title/description', () {
      const bare = QuotationDraft(laborHours: 1, hourlyRate: 10, vatRate: 21, title: '', description: null);
      expect(bare.toJson(), {'laborHours': 1.0, 'hourlyRate': 10.0, 'partsPrice': 0.0, 'materialCost': 0.0, 'vatRate': 21});
      const full = QuotationDraft(laborHours: 1, hourlyRate: 10, vatRate: 6, title: 'T', description: 'D', partsPrice: 5, materialCost: 2);
      expect(full.toJson(), {
        'title': 'T',
        'description': 'D',
        'laborHours': 1.0,
        'hourlyRate': 10.0,
        'partsPrice': 5.0,
        'materialCost': 2.0,
        'vatRate': 6,
      });
    });
  });
}
