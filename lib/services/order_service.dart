import 'dart:convert';

import 'package:flutter/services.dart';

import '../core/constants/app_constants.dart';
import '../models/order.dart';

/// Exception thrown when loading or parsing order data fails.
class OrderLoadException implements Exception {
  const OrderLoadException(this.message);

  final String message;

  @override
  String toString() => 'OrderLoadException: $message';
}

/// Service responsible for loading, parsing, filtering, and sorting orders.
class OrderService {
  OrderService({
    AssetBundle? assetBundle,
    this.assetPath = AppConstants.ordersAssetPath,
  }) : _assetBundle = assetBundle ?? rootBundle;

  final AssetBundle _assetBundle;
  final String assetPath;

  /// Loads orders from the bundled JSON asset.
  Future<List<Order>> loadOrders() async {
    try {
      final rawJson = await _assetBundle.loadString(assetPath);
      return parseOrders(rawJson);
    } on OrderLoadException {
      rethrow;
    } catch (error) {
      throw OrderLoadException('Failed to load orders: $error');
    }
  }

  /// Parses a JSON string containing an `orders` list into [Order] objects.
  List<Order> parseOrders(String rawJson) {
    try {
      final decoded = jsonDecode(rawJson);
      if (decoded is! Map<String, dynamic>) {
        throw const OrderLoadException('Root JSON must be an object.');
      }

      final rawOrders = decoded['orders'];
      if (rawOrders is! List) {
        throw const OrderLoadException('Missing "orders" array in JSON.');
      }

      return rawOrders
          .map((item) => Order.fromJson(Map<String, dynamic>.from(item as Map)))
          .toList(growable: false);
    } on OrderLoadException {
      rethrow;
    } catch (error) {
      throw OrderLoadException('Invalid orders JSON format: $error');
    }
  }

  /// Returns a new filtered and sorted list without mutating [orders].
  List<Order> filterAndSort({
    required List<Order> orders,
    required String query,
    required OrderSortOption sortOption,
  }) {
    final normalizedQuery = _normalizeArabic(query);

    final filtered = normalizedQuery.isEmpty
        ? List<Order>.from(orders)
        : orders
            .where(
              (order) => _normalizeArabic(order.customer).contains(normalizedQuery),
            )
            .toList();

    filtered.sort((a, b) {
      switch (sortOption) {
        case OrderSortOption.dateDesc:
          return b.createdAt.compareTo(a.createdAt);
        case OrderSortOption.dateAsc:
          return a.createdAt.compareTo(b.createdAt);
        case OrderSortOption.amountDesc:
          return b.total.compareTo(a.total);
        case OrderSortOption.amountAsc:
          return a.total.compareTo(b.total);
      }
    });

    return filtered;
  }

  /// Normalizes whitespace and common Arabic letter variants for resilient search.
  String _normalizeArabic(String input) {
    return input
        .trim()
        .replaceAll(RegExp(r'\s+'), ' ')
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ى', 'ي')
        .replaceAll('ة', 'ه')
        .toLowerCase();
  }
}
