/// Route paths and names for the Dukkani application.
abstract final class AppRoutes {
  // Root Shell Tabs (RTL order: Home -> Products -> Invoices -> Debts -> More)
  static const String home = '/';
  static const String products = '/products';
  static const String invoices = '/invoices';
  static const String debts = '/debts';
  static const String more = '/more';

  // Onboarding & First Launch (90.01-90.17)
  static const String onboarding = '/onboarding';

  // Home & POS Flow (01.02, 02.xx, 90.40-90.62)
  static const String notifications = '/notifications';
  static const String barcodeScanner = '/pos/scanner';
  static const String manualSale = '/pos/manual';
  static const String invoiceReview = '/pos/review';
  static const String checkout = '/pos/checkout';
  static const String saleSuccess = '/pos/success';

  // Products & Inventory Flow (04.07-04.32, 90.88-90.106)
  static const String categories = 'categories';
  static const String categoriesPath = '/products/categories';

  static const String addCategory = 'new';
  static const String addCategoryPath = '/products/categories/new';

  static const String categoryProducts = 'category/:categoryId';
  static String categoryProductsPath(String categoryId) =>
      '/products/category/$categoryId';

  static const String stockAlerts = 'alerts';
  static const String stockAlertsPath = '/products/alerts';

  static const String productArchive = 'archive';
  static const String productArchivePath = '/products/archive';

  static const String batchesExpiry = 'batches';
  static const String batchesExpiryPath = '/products/batches';

  static const String packagingUnits = 'units';
  static const String packagingUnitsPath = '/products/units';

  static const String excelImport = 'excel-import';
  static const String excelImportPath = '/products/excel-import';

  static const String addProduct = 'add';
  static const String addProductPath = '/products/add';

  static const String productDetails = ':productId';
  static String productDetailsPath(String productId) => '/products/$productId';

  static const String editProduct = 'edit';
  static String editProductPath(String productId) => '/products/$productId/edit';

  static const String restockProduct = 'restock';
  static String restockProductPath(String productId) =>
      '/products/$productId/restock';

  static const String recordDamaged = 'damaged';
  static String recordDamagedPath(String productId) =>
      '/products/$productId/damaged';

  static const String adjustStock = 'adjust';
  static String adjustStockPath(String productId) =>
      '/products/$productId/adjust';

  static const String editProductPrice = 'price';
  static String editProductPricePath(String productId) =>
      '/products/$productId/price';

  static const String productHistory = 'history';
  static String productHistoryPath(String productId) =>
      '/products/$productId/history';

  // Invoices, Purchases & Returns Sub-routes (03.09-03.15, 05.09-05.20, 06.04-06.27)
  static const String pendingInvoices = 'pending';
  static const String pendingInvoicesPath = '/invoices/pending';

  static const String saleDetails = 'sale/:invoiceId';
  static String saleDetailsPath(String invoiceId) => '/invoices/sale/$invoiceId';

  static const String newPurchase = 'new-purchase';
  static const String newPurchasePath = '/invoices/new-purchase';

  static const String payables = 'payables';
  static const String payablesPath = '/invoices/payables';

  static const String purchaseDetails = 'purchase/:invoiceId';
  static String purchaseDetailsPath(String invoiceId) =>
      '/invoices/purchase/$invoiceId';

  static const String newReturn = 'new-return';
  static const String newReturnPath = '/invoices/new-return';

  static const String exchangeProduct = 'exchange';
  static const String exchangeProductPath = '/invoices/exchange';

  static const String returnDetails = 'return/:returnId';
  static String returnDetailsPath(String returnId) =>
      '/invoices/return/$returnId';

  // Debt Sub-routes (90.108-90.114, 07.05-07.09)
  static const String archivedDebtors = 'archived';
  static const String archivedDebtorsPath = '/debts/archived';

  static const String addDebtor = 'add';
  static const String addDebtorPath = '/debts/add';

  static const String debtorDetails = ':debtorId';
  static String debtorDetailsPath(String debtorId) => '/debts/$debtorId';

  static const String debtMovementDetails = 'movement/:movementId';
  static String debtMovementDetailsPath(String debtorId, String movementId) =>
      '/debts/$debtorId/movement/$movementId';

  static const String editDebtor = 'edit';
  static String editDebtorPath(String debtorId) => '/debts/$debtorId/edit';

  static const String accountStatement = 'statement';
  static String accountStatementPath(String debtorId) =>
      '/debts/$debtorId/statement';

  // More Sub-hubs (08.xx, 09.04-09.59, 10.01-10.20)
  static const String storeInfo = 'store';
  static const String storeInfoPath = '/more/store';

  static const String cashBox = 'cashbox';
  static const String cashBoxPath = '/more/cashbox';

  static const String expenses = 'expenses';
  static const String expensesPath = '/more/expenses';

  static const String stocktaking = 'stocktaking';
  static const String stocktakingPath = '/more/stocktaking';

  static const String reports = 'reports';
  static const String reportsPath = '/more/reports';

  static const String reportDetail = ':reportId';
  static String reportDetailPath(String reportId) => '/more/reports/$reportId';

  static const String backup = 'backup';
  static const String backupPath = '/more/backup';

  static const String settings = 'settings';
  static const String settingsPath = '/more/settings';
}

/// Named route identifiers for [GoRouter].
abstract final class AppRouteNames {
  static const String onboarding = 'onboarding';
  static const String home = 'home';
  static const String notifications = 'notifications';
  static const String barcodeScanner = 'barcodeScanner';
  static const String manualSale = 'manualSale';
  static const String invoiceReview = 'invoiceReview';
  static const String checkout = 'checkout';
  static const String saleSuccess = 'saleSuccess';

  static const String products = 'products';
  static const String categories = 'categories';
  static const String addCategory = 'addCategory';
  static const String categoryProducts = 'categoryProducts';
  static const String stockAlerts = 'stockAlerts';
  static const String productArchive = 'productArchive';
  static const String batchesExpiry = 'batchesExpiry';
  static const String packagingUnits = 'packagingUnits';
  static const String excelImport = 'excelImport';
  static const String addProduct = 'addProduct';
  static const String productDetails = 'productDetails';
  static const String editProduct = 'editProduct';
  static const String restockProduct = 'restockProduct';
  static const String recordDamaged = 'recordDamaged';
  static const String adjustStock = 'adjustStock';
  static const String editProductPrice = 'editProductPrice';
  static const String productHistory = 'productHistory';

  static const String invoices = 'invoices';
  static const String pendingInvoices = 'pendingInvoices';
  static const String saleDetails = 'saleDetails';
  static const String newPurchase = 'newPurchase';
  static const String payables = 'payables';
  static const String purchaseDetails = 'purchaseDetails';
  static const String newReturn = 'newReturn';
  static const String exchangeProduct = 'exchangeProduct';
  static const String returnDetails = 'returnDetails';

  static const String debts = 'debts';
  static const String archivedDebtors = 'archivedDebtors';
  static const String addDebtor = 'addDebtor';
  static const String debtorDetails = 'debtorDetails';
  static const String debtMovementDetails = 'debtMovementDetails';
  static const String editDebtor = 'editDebtor';
  static const String accountStatement = 'accountStatement';

  static const String more = 'more';
  static const String storeInfo = 'storeInfo';
  static const String cashBox = 'cashBox';
  static const String expenses = 'expenses';
  static const String stocktaking = 'stocktaking';
  static const String reports = 'reports';
  static const String reportDetail = 'reportDetail';
  static const String backup = 'backup';
  static const String settings = 'settings';
}
