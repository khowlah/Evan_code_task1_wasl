import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_text_styles.dart';
import '../models/order.dart';
import '../services/order_service.dart';
import '../widgets/common/empty_view.dart';
import '../widgets/common/error_view.dart';
import '../widgets/common/loading_view.dart';
import '../widgets/layout/dashboard_header.dart';
import '../widgets/layout/dashboard_sidebar.dart';
import '../widgets/orders/order_card.dart';
import '../widgets/orders/orders_search_field.dart';
import '../widgets/orders/orders_sort_dropdown.dart';
import '../widgets/orders/orders_table.dart';
import '../widgets/statistics/statistics_section.dart';

/// Main responsive orders dashboard screen supporting RTL desktop and mobile layouts.
class OrdersScreen extends StatefulWidget {
  OrdersScreen({
    super.key,
    OrderService? orderService,
    this.currentDate,
  }) : orderService = orderService ?? OrderService();

  final OrderService orderService;
  final DateTime? currentDate;

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  bool _isLoading = true;
  String? _errorMessage;
  List<Order> _allOrders = const [];
  List<Order> _visibleOrders = const [];
  String _searchQuery = '';
  OrderSortOption _sortOption = OrderSortOption.dateDesc;
  int _activeNavIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadOrders() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final orders = await widget.orderService.loadOrders();
      if (!mounted) return;

      setState(() {
        _allOrders = orders;
        _isLoading = false;
        _applyFilters();
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _errorMessage = error.toString();
      });
    }
  }

  void _applyFilters() {
    _visibleOrders = widget.orderService.filterAndSort(
      orders: _allOrders,
      query: _searchQuery,
      sortOption: _sortOption,
    );
  }

  void _onSearchChanged(String value) {
    setState(() {
      _searchQuery = value;
      _applyFilters();
    });
  }

  void _clearSearch() {
    _searchController.clear();
    _onSearchChanged('');
  }

  void _onSortChanged(OrderSortOption option) {
    setState(() {
      _sortOption = option;
      _applyFilters();
    });
  }

  void _onSelectSection(int index, {bool closeDrawer = false}) {
    setState(() {
      _activeNavIndex = index;
    });

    if (closeDrawer) {
      Navigator.of(context).pop();
    }

    if (!_scrollController.hasClients) return;
    final targetOffset = index == 0 ? 0.0 : 180.0;
    _scrollController.animateTo(
      targetOffset,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= AppConstants.desktopBreakpoint;
        final isMobile = constraints.maxWidth < AppConstants.tabletBreakpoint;

        return Scaffold(
          key: _scaffoldKey,
          drawer: isDesktop
              ? null
              : Drawer(
                  child: DashboardSidebar(
                    activeIndex: _activeNavIndex,
                    onSelectSection: (index) =>
                        _onSelectSection(index, closeDrawer: true),
                  ),
                ),
          body: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (isDesktop)
                DashboardSidebar(
                  activeIndex: _activeNavIndex,
                  onSelectSection: _onSelectSection,
                ),
              Expanded(
                child: SafeArea(
                  child: _buildBody(isDesktop: isDesktop, isMobile: isMobile),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBody({required bool isDesktop, required bool isMobile}) {
    final horizontalPadding =
        isMobile ? AppConstants.spaceLg : AppConstants.spaceXl;

    return SingleChildScrollView(
      controller: _scrollController,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: AppConstants.spaceXl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DashboardHeader(
            isCompact: isMobile,
            currentDate: widget.currentDate,
            onMenuPressed: isDesktop
                ? null
                : () => _scaffoldKey.currentState?.openDrawer(),
          ),
          const SizedBox(height: AppConstants.spaceXl),
          if (_isLoading)
            const LoadingView()
          else if (_errorMessage != null)
            ErrorView(onRetry: _loadOrders)
          else ...[
            StatisticsSection(orders: _allOrders, isMobile: isMobile),
            const SizedBox(height: AppConstants.spaceXl),
            _buildOrdersHeader(isMobile: isMobile),
            const SizedBox(height: AppConstants.spaceLg),
            _buildOrdersContent(isDesktop: isDesktop),
          ],
        ],
      ),
    );
  }

  Widget _buildOrdersHeader({required bool isMobile}) {
    final countText =
        '${AppConstants.ordersSectionTitle} (${_visibleOrders.length})';

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(countText, style: AppTextStyles.sectionTitle),
          const SizedBox(height: AppConstants.spaceMd),
          OrdersSearchField(
            controller: _searchController,
            onChanged: _onSearchChanged,
            onClear: _clearSearch,
          ),
          const SizedBox(height: AppConstants.spaceSm),
          OrdersSortDropdown(
            value: _sortOption,
            onChanged: _onSortChanged,
          ),
        ],
      );
    }

    return Row(
      children: [
        Expanded(
          child: Text(countText, style: AppTextStyles.sectionTitle),
        ),
        SizedBox(
          width: 280,
          child: OrdersSearchField(
            controller: _searchController,
            onChanged: _onSearchChanged,
            onClear: _clearSearch,
          ),
        ),
        const SizedBox(width: AppConstants.spaceMd),
        SizedBox(
          width: 230,
          child: OrdersSortDropdown(
            value: _sortOption,
            onChanged: _onSortChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildOrdersContent({required bool isDesktop}) {
    if (_allOrders.isEmpty) {
      return const Card(
        child: EmptyView(
          title: AppConstants.emptyDataTitle,
          description: AppConstants.emptyDataDescription,
          icon: Icons.inbox_outlined,
        ),
      );
    }

    if (_visibleOrders.isEmpty) {
      return Card(
        child: EmptyView(
          title: AppConstants.emptySearchTitle,
          description: AppConstants.emptySearchDescription,
          icon: Icons.search_off_rounded,
          onReset: _clearSearch,
          resetLabel: 'عرض جميع الطلبات',
        ),
      );
    }

    if (isDesktop) {
      return OrdersTable(orders: _visibleOrders);
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _visibleOrders.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppConstants.spaceMd),
      itemBuilder: (context, index) => OrderCard(order: _visibleOrders[index]),
    );
  }
}
