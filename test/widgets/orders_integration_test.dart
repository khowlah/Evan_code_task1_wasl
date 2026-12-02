import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wassil/core/constants/app_constants.dart';
import 'package:wassil/core/theme/app_theme.dart';
import 'package:wassil/models/order.dart';
import 'package:wassil/screens/orders_screen.dart';
import 'package:wassil/services/order_service.dart';
import 'package:wassil/widgets/orders/order_card.dart';
import 'package:wassil/widgets/orders/orders_table.dart';

class _LocalFileAssetBundle extends AssetBundle {
  _LocalFileAssetBundle(this._content);

  final String _content;

  @override
  Future<ByteData> load(String key) async {
    final bytes = utf8.encode(_content);
    return ByteData.sublistView(Uint8List.fromList(bytes));
  }

  @override
  Future<String> loadString(String key, {bool cache = true}) async => _content;
}

Widget _buildApp(OrderService orderService) {
  return MaterialApp(
    theme: AppTheme.lightTheme,
    builder: (context, child) => Directionality(
      textDirection: TextDirection.rtl,
      child: child ?? const SizedBox.shrink(),
    ),
    home: OrdersScreen(
      orderService: orderService,
      currentDate: DateTime(2026, 12, 2),
    ),
  );
}

void main() {
  late OrderService realJsonOrderService;

  setUpAll(() {
    final jsonContent = File(AppConstants.ordersAssetPath).readAsStringSync();
    realJsonOrderService = OrderService(
      assetBundle: _LocalFileAssetBundle(jsonContent),
    );
  });

  group('WASSIL end-to-end user journey', () {
    testWidgets('desktop journey: load 22 orders, search, sort, and reset',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1366, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(_buildApp(realJsonOrderService));
      await tester.pumpAndSettle();

      // Verifies all 22 orders loaded from assets/data/orders.json.
      expect(find.text('22'), findsOneWidget);
      expect(find.byType(OrdersTable), findsOneWidget);
      expect(find.text('محمد الحميري'), findsOneWidget);

      // Search for a specific customer.
      await tester.enterText(find.byType(TextField), 'سارة');
      await tester.pumpAndSettle();
      expect(find.text('سارة المقطري'), findsOneWidget);
      expect(find.text('محمد الحميري'), findsNothing);

      // Clear search via clear icon and return to all 22 orders.
      await tester.tap(find.byIcon(Icons.close_rounded));
      await tester.pumpAndSettle();
      expect(find.text('${AppConstants.ordersSectionTitle} (22)'), findsOneWidget);

      // Sort by lowest amount first.
      await tester.tap(find.byType(DropdownButtonFormField<OrderSortOption>));
      await tester.pumpAndSettle();
      await tester.tap(find.text(OrderSortOption.amountAsc.label).last);
      await tester.pumpAndSettle();

      final lowestOrderTop = tester.getTopLeft(find.text('W-1045')).dy;
      final highestOrderTop = tester.getTopLeft(find.text('W-1043')).dy;
      expect(lowestOrderTop, lessThan(highestOrderTop));
    });

    testWidgets('mobile journey: renders OrderCard list without overflow',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(_buildApp(realJsonOrderService));
      await tester.pumpAndSettle();

      expect(find.byType(OrdersTable), findsNothing);
      expect(find.byType(OrderCard), findsWidgets);
      expect(find.byIcon(Icons.menu_rounded), findsOneWidget);
    });
  });
}
