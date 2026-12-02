import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wassil/core/constants/app_constants.dart';
import 'package:wassil/core/theme/app_theme.dart';
import 'package:wassil/models/order.dart';
import 'package:wassil/screens/orders_screen.dart';
import 'package:wassil/services/order_service.dart';

class _FakeOrderService extends OrderService {
  _FakeOrderService({
    required this.onLoad,
  });

  final Future<List<Order>> Function() onLoad;

  @override
  Future<List<Order>> loadOrders() => onLoad();
}

List<Order> _sampleOrders() {
  return [
    Order(
      id: 'W-1040',
      customer: 'محمد الحميري',
      phone: '+967771000000',
      total: 36000,
      currency: 'YER',
      deliveryFee: 1500,
      createdAt: DateTime(2026, 11, 1, 8, 0),
      status: OrderStatus.newOrder,
      statusAr: 'جديد',
      address: 'صنعاء، حدة',
      items: const [],
      timeline: const [],
    ),
    Order(
      id: 'W-1041',
      customer: 'فاطمة العريقي',
      phone: '+967771004111',
      total: 19200,
      currency: 'YER',
      deliveryFee: 1500,
      createdAt: DateTime(2026, 11, 2, 9, 7),
      status: OrderStatus.onTheWay,
      statusAr: 'في الطريق',
      address: 'صنعاء، الأصبحي',
      items: const [],
      timeline: const [],
    ),
    Order(
      id: 'W-1042',
      customer: 'عبدالله الشامي',
      phone: '+967771008222',
      total: 30500,
      currency: 'YER',
      deliveryFee: 1500,
      createdAt: DateTime(2026, 11, 3, 10, 14),
      status: OrderStatus.delivered,
      statusAr: 'تم التوصيل',
      address: 'صنعاء، شارع الستين',
      items: const [],
      timeline: const [],
    ),
  ];
}

Widget _wrapScreen(OrdersScreen screen) {
  return MaterialApp(
    theme: AppTheme.lightTheme,
    builder: (context, child) => Directionality(
      textDirection: TextDirection.rtl,
      child: child ?? const SizedBox.shrink(),
    ),
    home: screen,
  );
}

void main() {
  group('OrdersScreen widget tests', () {
    testWidgets('shows loading state while orders are loading', (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 800));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      final completer = Completer<List<Order>>();
      final service = _FakeOrderService(onLoad: () => completer.future);

      await tester.pumpWidget(_wrapScreen(OrdersScreen(orderService: service)));

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text(AppConstants.loadingMessage), findsOneWidget);

      completer.complete(_sampleOrders());
      await tester.pumpAndSettle();
    });

    testWidgets('shows error state and retries successfully', (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 800));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      var shouldFail = true;
      final service = _FakeOrderService(
        onLoad: () async {
          if (shouldFail) {
            throw const OrderLoadException('Simulated load error');
          }
          return _sampleOrders();
        },
      );

      await tester.pumpWidget(_wrapScreen(OrdersScreen(orderService: service)));
      await tester.pumpAndSettle();

      expect(find.text(AppConstants.errorTitle), findsOneWidget);
      expect(find.text(AppConstants.retryLabel), findsOneWidget);

      shouldFail = false;
      await tester.tap(find.text(AppConstants.retryLabel));
      await tester.pumpAndSettle();

      expect(find.text(AppConstants.errorTitle), findsNothing);
      expect(find.text('محمد الحميري'), findsOneWidget);
    });

    testWidgets('renders dashboard header, KPI cards, orders, and statuses',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 800));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      final service = _FakeOrderService(onLoad: () async => _sampleOrders());

      await tester.pumpWidget(
        _wrapScreen(
          OrdersScreen(
            orderService: service,
            currentDate: DateTime(2026, 12, 2),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text(AppConstants.dashboardTitle), findsWidgets);
      expect(find.text('إجمالي الطلبات'), findsOneWidget);
      expect(find.text('الطلبات الجديدة'), findsOneWidget);
      expect(find.text('الطلبات التي تم توصيلها'), findsOneWidget);

      expect(find.text('3'), findsOneWidget);
      expect(find.text('1'), findsNWidgets(2));

      expect(find.text('W-1040'), findsOneWidget);
      expect(find.text('محمد الحميري'), findsOneWidget);
      expect(find.text('جديد'), findsOneWidget);
      expect(find.text('في الطريق'), findsOneWidget);
      expect(find.text('تم التوصيل'), findsOneWidget);
    });

    testWidgets('filters by customer name and shows empty state when no match',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 800));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      final service = _FakeOrderService(onLoad: () async => _sampleOrders());

      await tester.pumpWidget(_wrapScreen(OrdersScreen(orderService: service)));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'فاطمة');
      await tester.pumpAndSettle();

      expect(find.text('فاطمة العريقي'), findsOneWidget);
      expect(find.text('محمد الحميري'), findsNothing);

      await tester.enterText(find.byType(TextField), 'غير موجود');
      await tester.pumpAndSettle();

      expect(find.text(AppConstants.emptySearchTitle), findsOneWidget);
      expect(find.text(AppConstants.emptySearchDescription), findsOneWidget);
    });

    testWidgets('sorts orders using sort dropdown', (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 800));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      final service = _FakeOrderService(onLoad: () async => _sampleOrders());

      await tester.pumpWidget(_wrapScreen(OrdersScreen(orderService: service)));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(DropdownButtonFormField<OrderSortOption>));
      await tester.pumpAndSettle();

      await tester.tap(find.text(OrderSortOption.amountDesc.label).last);
      await tester.pumpAndSettle();

      final firstOrderTop = tester.getTopLeft(find.text('W-1040')).dy;
      final secondOrderTop = tester.getTopLeft(find.text('W-1042')).dy;
      expect(firstOrderTop, lessThan(secondOrderTop));
    });
  });
}
