/// Supported order lifecycle statuses.
enum OrderStatus {
  newOrder('new', 'جديد'),
  onTheWay('on_the_way', 'في الطريق'),
  delivered('delivered', 'تم التوصيل');

  const OrderStatus(this.value, this.arabicLabel);

  final String value;
  final String arabicLabel;

  static OrderStatus fromString(String raw) {
    return OrderStatus.values.firstWhere(
      (status) => status.value == raw,
      orElse: () => throw FormatException('Unknown order status: $raw'),
    );
  }
}

/// Sorting options exposed in the dashboard UI.
enum OrderSortOption {
  dateDesc('التاريخ: الأحدث أولاً'),
  dateAsc('التاريخ: الأقدم أولاً'),
  amountDesc('المبلغ: الأعلى أولاً'),
  amountAsc('المبلغ: الأقل أولاً');

  const OrderSortOption(this.label);

  final String label;
}

/// Line item inside an [Order].
class OrderItem {
  const OrderItem({
    required this.name,
    required this.qty,
    required this.price,
  });

  final String name;
  final int qty;
  final int price;

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      name: _requireString(json, 'name'),
      qty: _requireInt(json, 'qty'),
      price: _requireInt(json, 'price'),
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'qty': qty,
        'price': price,
      };
}

/// Timeline milestone recorded for an [Order].
class OrderTimelineEntry {
  const OrderTimelineEntry({
    required this.step,
    required this.at,
  });

  final String step;
  final DateTime at;

  factory OrderTimelineEntry.fromJson(Map<String, dynamic> json) {
    return OrderTimelineEntry(
      step: _requireString(json, 'step'),
      at: DateTime.parse(_requireString(json, 'at')),
    );
  }

  Map<String, dynamic> toJson() => {
        'step': step,
        'at': at.toIso8601String(),
      };
}

/// Domain model representing a customer order in WASSIL.
class Order {
  const Order({
    required this.id,
    required this.customer,
    required this.phone,
    required this.total,
    required this.currency,
    required this.deliveryFee,
    required this.createdAt,
    required this.status,
    required this.statusAr,
    required this.address,
    required this.items,
    required this.timeline,
  });

  final String id;
  final String customer;
  final String phone;
  final int total;
  final String currency;
  final int deliveryFee;
  final DateTime createdAt;
  final OrderStatus status;
  final String statusAr;
  final String address;
  final List<OrderItem> items;
  final List<OrderTimelineEntry> timeline;

  factory Order.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'];
    final rawTimeline = json['timeline'];

    if (rawItems is! List || rawTimeline is! List) {
      throw const FormatException('Order items and timeline must be lists.');
    }

    final status = OrderStatus.fromString(_requireString(json, 'status'));

    return Order(
      id: _requireString(json, 'id'),
      customer: _requireString(json, 'customer'),
      phone: _requireString(json, 'phone'),
      total: _requireInt(json, 'total'),
      currency: _requireString(json, 'currency'),
      deliveryFee: _requireInt(json, 'delivery_fee'),
      createdAt: DateTime.parse(_requireString(json, 'created_at')),
      status: status,
      statusAr: json['status_ar'] is String
          ? json['status_ar'] as String
          : status.arabicLabel,
      address: _requireString(json, 'address'),
      items: rawItems
          .map((item) => OrderItem.fromJson(Map<String, dynamic>.from(item as Map)))
          .toList(growable: false),
      timeline: rawTimeline
          .map(
            (entry) => OrderTimelineEntry.fromJson(
              Map<String, dynamic>.from(entry as Map),
            ),
          )
          .toList(growable: false),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'customer': customer,
        'phone': phone,
        'total': total,
        'currency': currency,
        'delivery_fee': deliveryFee,
        'created_at': createdAt.toIso8601String(),
        'status': status.value,
        'status_ar': statusAr,
        'address': address,
        'items': items.map((item) => item.toJson()).toList(growable: false),
        'timeline': timeline.map((entry) => entry.toJson()).toList(growable: false),
      };
}

String _requireString(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value is! String || value.trim().isEmpty) {
    throw FormatException('Missing or invalid string field: $key');
  }
  return value;
}

int _requireInt(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value is int) {
    return value;
  }
  if (value is num) {
    return value.toInt();
  }
  throw FormatException('Missing or invalid integer field: $key');
}
