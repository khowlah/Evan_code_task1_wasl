import 'package:flutter_test/flutter_test.dart';
import 'package:wassil/models/order.dart';
import 'package:wassil/services/order_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('OrderService', () {
    late OrderService service;

    setUp(() {
      service = OrderService();
    });

    test('loads all 22 orders from bundled JSON asset', () async {
      final orders = await service.loadOrders();

      expect(orders, hasLength(22));
      expect(orders.first.id, 'W-1040');
      expect(orders.first.customer, 'محمد الحميري');
      expect(orders.last.id, 'W-1061');
      expect(orders.last.customer, 'رنا الأهدل');
    });

    test('filters orders by customer name without mutating original list', () async {
      final orders = await service.loadOrders();
      final originalFirstId = orders.first.id;

      final result = service.filterAndSort(
        orders: orders,
        query: '  فاطمة  ',
        sortOption: OrderSortOption.dateDesc,
      );

      expect(result, hasLength(1));
      expect(result.first.customer, 'فاطمة العريقي');
      expect(orders, hasLength(22));
      expect(orders.first.id, originalFirstId);
    });

    test('returns empty list when searching for non-existent customer', () async {
      final orders = await service.loadOrders();

      final result = service.filterAndSort(
        orders: orders,
        query: 'اسم غير موجود نهائيا',
        sortOption: OrderSortOption.dateDesc,
      );

      expect(result, isEmpty);
    });

    test('sorts orders by date ascending and descending', () async {
      final orders = await service.loadOrders();

      final asc = service.filterAndSort(
        orders: orders,
        query: '',
        sortOption: OrderSortOption.dateAsc,
      );
      expect(asc.first.id, 'W-1040');
      expect(asc.last.id, 'W-1061');

      final desc = service.filterAndSort(
        orders: orders,
        query: '',
        sortOption: OrderSortOption.dateDesc,
      );
      expect(desc.first.id, 'W-1061');
      expect(desc.last.id, 'W-1040');
    });

    test('sorts orders by total amount ascending and descending', () async {
      final orders = await service.loadOrders();

      final asc = service.filterAndSort(
        orders: orders,
        query: '',
        sortOption: OrderSortOption.amountAsc,
      );
      expect(asc.first.total, 13200);
      expect(asc.last.total, 113300);

      final desc = service.filterAndSort(
        orders: orders,
        query: '',
        sortOption: OrderSortOption.amountDesc,
      );
      expect(desc.first.total, 113300);
      expect(desc.last.total, 13200);
    });

    test('throws OrderLoadException on invalid JSON', () {
      expect(
        () => service.parseOrders('{invalid json'),
        throwsA(isA<OrderLoadException>()),
      );

      expect(
        () => service.parseOrders('{"note": "missing orders"}'),
        throwsA(isA<OrderLoadException>()),
      );
    });
  });
}
