import 'package:flutter_test/flutter_test.dart';
import 'package:wassil/models/order.dart';

void main() {
  group('Order model', () {
    test('parses valid JSON and serializes back with toJson', () {
      final json = <String, dynamic>{
        'id': 'W-1040',
        'customer': 'محمد الحميري',
        'phone': '+967771000000',
        'total': 36000,
        'currency': 'YER',
        'delivery_fee': 1500,
        'created_at': '2026-11-01T08:00:00+03:00',
        'status': 'new',
        'status_ar': 'جديد',
        'address': 'صنعاء، حدة',
        'items': [
          {'name': 'رز بسمتي 10 كيلو', 'qty': 1, 'price': 18000},
        ],
        'timeline': [
          {'step': 'استلمنا الطلب', 'at': '2026-11-01T08:00:00+03:00'},
        ],
      };

      final order = Order.fromJson(json);

      expect(order.id, 'W-1040');
      expect(order.customer, 'محمد الحميري');
      expect(order.total, 36000);
      expect(order.currency, 'YER');
      expect(order.deliveryFee, 1500);
      expect(order.status, OrderStatus.newOrder);
      expect(order.statusAr, 'جديد');
      expect(order.items, hasLength(1));
      expect(order.items.first.name, 'رز بسمتي 10 كيلو');
      expect(order.timeline, hasLength(1));

      final roundTrip = order.toJson();
      expect(roundTrip['id'], 'W-1040');
      expect(roundTrip['status'], 'new');
      expect(roundTrip['delivery_fee'], 1500);
    });

    test('throws FormatException for unknown status', () {
      final json = <String, dynamic>{
        'id': 'W-9999',
        'customer': 'عميل',
        'phone': '+967770000000',
        'total': 1000,
        'currency': 'YER',
        'delivery_fee': 500,
        'created_at': '2026-11-01T08:00:00+03:00',
        'status': 'cancelled',
        'status_ar': 'ملغي',
        'address': 'صنعاء',
        'items': <dynamic>[],
        'timeline': <dynamic>[],
      };

      expect(() => Order.fromJson(json), throwsFormatException);
    });
  });
}
