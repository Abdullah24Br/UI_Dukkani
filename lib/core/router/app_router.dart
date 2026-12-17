import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/debts/presentation/screens/account_statement_screen.dart';
import '../../features/debts/presentation/screens/add_debtor_screen.dart';
import '../../features/debts/presentation/screens/archived_debtors_screen.dart';
import '../../features/debts/presentation/screens/debt_movement_details_screen.dart';
import '../../features/debts/presentation/screens/debtor_details_screen.dart';
import '../../features/debts/presentation/screens/debts_screen.dart';
import '../../features/debts/presentation/screens/edit_debtor_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/home/presentation/screens/notifications_screen.dart';
import '../../features/invoices/presentation/screens/exchange_flow_screen.dart';
import '../../features/invoices/presentation/screens/invoices_hub_screen.dart';
import '../../features/invoices/presentation/screens/new_purchase_screen.dart';
import '../../features/invoices/presentation/screens/new_return_screen.dart';
import '../../features/invoices/presentation/screens/payables_screen.dart';
import '../../features/invoices/presentation/screens/pending_invoices_screen.dart';
import '../../features/invoices/presentation/screens/purchase_details_screen.dart';
import '../../features/invoices/presentation/screens/return_details_screen.dart';
import '../../features/invoices/presentation/screens/sale_invoice_details_screen.dart';
import '../../features/more/presentation/screens/backup_restore_screen.dart';
import '../../features/more/presentation/screens/cash_box_screen.dart';
import '../../features/more/presentation/screens/expenses_screen.dart';
import '../../features/more/presentation/screens/more_screen.dart';
import '../../features/more/presentation/screens/report_detail_screen.dart';
import '../../features/more/presentation/screens/reports_hub_screen.dart';
import '../../features/more/presentation/screens/settings_hub_screen.dart';
import '../../features/more/presentation/screens/stocktaking_screen.dart';
import '../../features/more/presentation/screens/store_info_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_flow_screen.dart';
import '../../features/pos/presentation/screens/barcode_scanner_screen.dart';
import '../../features/pos/presentation/screens/checkout_screen.dart';
import '../../features/pos/presentation/screens/invoice_review_screen.dart';
import '../../features/pos/presentation/screens/manual_sale_screen.dart';
import '../../features/pos/presentation/screens/sale_success_screen.dart';
import '../../features/products/presentation/screens/batches_expiry_screen.dart';
import '../../features/products/presentation/screens/categories_management_screen.dart';
import '../../features/products/presentation/screens/category_form_screen.dart';
import '../../features/products/presentation/screens/category_products_screen.dart';
import '../../features/products/presentation/screens/edit_product_price_screen.dart';
import '../../features/products/presentation/screens/excel_import_screen.dart';
import '../../features/products/presentation/screens/packaging_units_screen.dart';
import '../../features/products/presentation/screens/product_archive_screen.dart';
import '../../features/products/presentation/screens/product_details_screen.dart';
import '../../features/products/presentation/screens/product_form_screen.dart';
import '../../features/products/presentation/screens/product_history_screen.dart';
import '../../features/products/presentation/screens/products_screen.dart';
import '../../features/products/presentation/screens/record_damaged_screen.dart';
import '../../features/products/presentation/screens/restock_product_screen.dart';
import '../../features/products/presentation/screens/stock_adjustment_screen.dart';
import '../../features/products/presentation/screens/stock_alerts_screen.dart';
import '../widgets/dukkani_floating_nav_bar.dart';
import 'app_routes.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'root');

/// Central [GoRouter] configuration for Dukkani with 5-tab shell navigation.
abstract final class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.home,
    routes: [
      // Top-level pushed flows (no bottom nav)
      GoRoute(
        path: AppRoutes.onboarding,
        name: AppRouteNames.onboarding,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const OnboardingFlowScreen(),
      ),
      GoRoute(
        path: AppRoutes.notifications,
        name: AppRouteNames.notifications,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: AppRoutes.barcodeScanner,
        name: AppRouteNames.barcodeScanner,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const BarcodeScannerScreen(),
      ),
      GoRoute(
        path: AppRoutes.manualSale,
        name: AppRouteNames.manualSale,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ManualSaleScreen(),
      ),
      GoRoute(
        path: AppRoutes.invoiceReview,
        name: AppRouteNames.invoiceReview,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const InvoiceReviewScreen(),
      ),
      GoRoute(
        path: AppRoutes.checkout,
        name: AppRouteNames.checkout,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const CheckoutScreen(),
      ),
      GoRoute(
        path: AppRoutes.saleSuccess,
        name: AppRouteNames.saleSuccess,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SaleSuccessScreen(),
      ),

      // 5-Tab Floating Bottom Nav Shell
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _DukkaniShellScaffold(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                name: AppRouteNames.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.products,
                name: AppRouteNames.products,
                builder: (context, state) => const ProductsScreen(),
                routes: [
                  GoRoute(
                    path: AppRoutes.categories,
                    name: AppRouteNames.categories,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) =>
                        const CategoriesManagementScreen(),
                    routes: [
                      GoRoute(
                        path: AppRoutes.addCategory,
                        name: AppRouteNames.addCategory,
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) => const CategoryFormScreen(),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: AppRoutes.categoryProducts,
                    name: AppRouteNames.categoryProducts,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => CategoryProductsScreen(
                      categoryId: state.pathParameters['categoryId'] ?? 'food',
                    ),
                  ),
                  GoRoute(
                    path: AppRoutes.stockAlerts,
                    name: AppRouteNames.stockAlerts,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => StockAlertsScreen(
                      initialFilter: state.uri.queryParameters['type'] == 'out'
                          ? StockAlertFilter.outOfStock
                          : StockAlertFilter.shortage,
                    ),
                  ),
                  GoRoute(
                    path: AppRoutes.productArchive,
                    name: AppRouteNames.productArchive,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const ProductArchiveScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.batchesExpiry,
                    name: AppRouteNames.batchesExpiry,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const BatchesExpiryScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.packagingUnits,
                    name: AppRouteNames.packagingUnits,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const PackagingUnitsScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.excelImport,
                    name: AppRouteNames.excelImport,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const ExcelImportScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.addProduct,
                    name: AppRouteNames.addProduct,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const ProductFormScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.productDetails,
                    name: AppRouteNames.productDetails,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => ProductDetailsScreen(
                      productId: state.pathParameters['productId'] ?? '',
                    ),
                    routes: [
                      GoRoute(
                        path: AppRoutes.editProduct,
                        name: AppRouteNames.editProduct,
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) => ProductFormScreen(
                          productId: state.pathParameters['productId'] ?? '',
                        ),
                      ),
                      GoRoute(
                        path: AppRoutes.restockProduct,
                        name: AppRouteNames.restockProduct,
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) => RestockProductScreen(
                          productId: state.pathParameters['productId'] ?? '',
                        ),
                      ),
                      GoRoute(
                        path: AppRoutes.recordDamaged,
                        name: AppRouteNames.recordDamaged,
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) => RecordDamagedScreen(
                          productId: state.pathParameters['productId'] ?? '',
                        ),
                      ),
                      GoRoute(
                        path: AppRoutes.adjustStock,
                        name: AppRouteNames.adjustStock,
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) => StockAdjustmentScreen(
                          productId: state.pathParameters['productId'] ?? '',
                        ),
                      ),
                      GoRoute(
                        path: AppRoutes.editProductPrice,
                        name: AppRouteNames.editProductPrice,
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) => EditProductPriceScreen(
                          productId: state.pathParameters['productId'] ?? '',
                        ),
                      ),
                      GoRoute(
                        path: AppRoutes.productHistory,
                        name: AppRouteNames.productHistory,
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) => ProductHistoryScreen(
                          productId: state.pathParameters['productId'] ?? '',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.invoices,
                name: AppRouteNames.invoices,
                builder: (context, state) => InvoicesHubScreen(
                  initialTab: state.uri.queryParameters['tab'],
                ),
                routes: [
                  GoRoute(
                    path: AppRoutes.pendingInvoices,
                    name: AppRouteNames.pendingInvoices,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const PendingInvoicesScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.saleDetails,
                    name: AppRouteNames.saleDetails,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => SaleInvoiceDetailsScreen(
                      invoiceId: state.pathParameters['invoiceId'] ?? '',
                    ),
                  ),
                  GoRoute(
                    path: AppRoutes.newPurchase,
                    name: AppRouteNames.newPurchase,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const NewPurchaseScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.payables,
                    name: AppRouteNames.payables,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const PayablesScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.purchaseDetails,
                    name: AppRouteNames.purchaseDetails,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => PurchaseDetailsScreen(
                      invoiceId: state.pathParameters['invoiceId'] ?? '',
                    ),
                  ),
                  GoRoute(
                    path: AppRoutes.newReturn,
                    name: AppRouteNames.newReturn,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const NewReturnScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.exchangeProduct,
                    name: AppRouteNames.exchangeProduct,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const ExchangeFlowScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.returnDetails,
                    name: AppRouteNames.returnDetails,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => ReturnDetailsScreen(
                      returnId: state.pathParameters['returnId'] ?? '',
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.debts,
                name: AppRouteNames.debts,
                builder: (context, state) => const DebtsScreen(),
                routes: [
                  GoRoute(
                    path: AppRoutes.archivedDebtors,
                    name: AppRouteNames.archivedDebtors,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const ArchivedDebtorsScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.addDebtor,
                    name: AppRouteNames.addDebtor,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const AddDebtorScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.debtorDetails,
                    name: AppRouteNames.debtorDetails,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => DebtorDetailsScreen(
                      debtorId: state.pathParameters['debtorId'] ?? '',
                    ),
                    routes: [
                      GoRoute(
                        path: AppRoutes.debtMovementDetails,
                        name: AppRouteNames.debtMovementDetails,
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) => DebtMovementDetailsScreen(
                          debtorId: state.pathParameters['debtorId'] ?? '',
                          movementId: state.pathParameters['movementId'] ?? '',
                        ),
                      ),
                      GoRoute(
                        path: AppRoutes.editDebtor,
                        name: AppRouteNames.editDebtor,
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) => EditDebtorScreen(
                          debtorId: state.pathParameters['debtorId'] ?? '',
                        ),
                      ),
                      GoRoute(
                        path: AppRoutes.accountStatement,
                        name: AppRouteNames.accountStatement,
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) => AccountStatementScreen(
                          debtorId: state.pathParameters['debtorId'] ?? '',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.more,
                name: AppRouteNames.more,
                builder: (context, state) => const MoreScreen(),
                routes: [
                  GoRoute(
                    path: AppRoutes.storeInfo,
                    name: AppRouteNames.storeInfo,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const StoreInfoScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.cashBox,
                    name: AppRouteNames.cashBox,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const CashBoxScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.expenses,
                    name: AppRouteNames.expenses,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const ExpensesScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.stocktaking,
                    name: AppRouteNames.stocktaking,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const StocktakingScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.reports,
                    name: AppRouteNames.reports,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const ReportsHubScreen(),
                    routes: [
                      GoRoute(
                        path: AppRoutes.reportDetail,
                        name: AppRouteNames.reportDetail,
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (context, state) => ReportDetailScreen(
                          reportId: state.pathParameters['reportId'] ?? 'sales',
                        ),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: AppRoutes.backup,
                    name: AppRouteNames.backup,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const BackupRestoreScreen(),
                  ),
                  GoRoute(
                    path: AppRoutes.settings,
                    name: AppRouteNames.settings,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const SettingsHubScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

/// Root navigation shell featuring the floating pill [DukkaniFloatingNavBar].
class _DukkaniShellScaffold extends StatelessWidget {
  const _DukkaniShellScaffold({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: navigationShell,
      bottomNavigationBar: DukkaniFloatingNavBar(
        currentIndex: navigationShell.currentIndex,
        onTap: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
      ),
    );
  }
}
