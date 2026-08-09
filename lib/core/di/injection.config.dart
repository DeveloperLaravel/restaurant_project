// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:isar_community/isar.dart' as _i214;
import 'package:uuid/uuid.dart' as _i706;

import '../../features/categories/data/datasources/category_local_data_source.dart'
    as _i390;
import '../../features/categories/data/datasources/category_local_data_source_impl.dart'
    as _i578;
import '../../features/categories/data/repositories/category_repository_impl.dart'
    as _i894;
import '../../features/categories/domain/repositories/category_repository.dart'
    as _i266;
import '../../features/categories/domain/usecases/add_category.dart' as _i420;
import '../../features/categories/domain/usecases/delete_category.dart'
    as _i660;
import '../../features/categories/domain/usecases/get_active_categories.dart'
    as _i469;
import '../../features/categories/domain/usecases/get_categories.dart' as _i872;
import '../../features/categories/domain/usecases/search_categories.dart'
    as _i980;
import '../../features/categories/domain/usecases/toggle_category_status.dart'
    as _i72;
import '../../features/categories/domain/usecases/update_category.dart'
    as _i524;
import '../../features/categories/presentation/bloc/category_bloc.dart' as _i80;
import '../../features/orders/data/datasources/order_local_data_source.dart'
    as _i85;
import '../../features/orders/data/datasources/order_local_data_source_impl.dart'
    as _i1016;
import '../../features/orders/data/repositories/order_repository_impl.dart'
    as _i376;
import '../../features/orders/domain/repositories/order_repository.dart'
    as _i543;
import '../../features/orders/domain/usecases/cancel_order.dart' as _i594;
import '../../features/orders/domain/usecases/create_order.dart' as _i725;
import '../../features/orders/domain/usecases/delete_order.dart' as _i227;
import '../../features/orders/domain/usecases/get_order_by_id.dart' as _i43;
import '../../features/orders/domain/usecases/get_orders.dart' as _i941;
import '../../features/orders/domain/usecases/get_today_orders.dart' as _i353;
import '../../features/orders/domain/usecases/search_orders.dart' as _i112;
import '../../features/orders/presentation/bloc/order_bloc.dart' as _i298;
import '../../features/pos/data/repositories/pos_repository_impl.dart' as _i84;
import '../../features/pos/domain/repositories/pos_repository.dart' as _i511;
import '../../features/pos/domain/usecases/calculate_totals.dart' as _i77;
import '../../features/pos/domain/usecases/complete_sale.dart' as _i237;
import '../../features/pos/domain/usecases/print_order.dart' as _i576;
import '../../features/pos/presentation/bloc/pos_bloc.dart' as _i853;
import '../../features/products/data/datasources/product_local_data_source.dart'
    as _i823;
import '../../features/products/data/datasources/product_local_data_source_impl.dart'
    as _i27;
import '../../features/products/data/repositories/product_repository_impl.dart'
    as _i764;
import '../../features/products/data/services/product_image_service.dart'
    as _i515;
import '../../features/products/domain/repositories/product_repository.dart'
    as _i963;
import '../../features/products/domain/usecases/add_product.dart' as _i380;
import '../../features/products/domain/usecases/delete_product.dart' as _i803;
import '../../features/products/domain/usecases/get_active_products.dart'
    as _i699;
import '../../features/products/domain/usecases/get_products.dart' as _i143;
import '../../features/products/domain/usecases/toggle_product_availability.dart'
    as _i211;
import '../../features/products/domain/usecases/toggle_product_status.dart'
    as _i843;
import '../../features/products/domain/usecases/update_product.dart' as _i1073;
import '../../features/products/presentation/bloc/product_bloc.dart' as _i28;
import '../../features/reports/data/datasources/reports_local_data_source.dart'
    as _i827;
import '../../features/reports/data/datasources/reports_local_data_source_impl.dart'
    as _i170;
import '../../features/reports/data/repositories/reports_repository_impl.dart'
    as _i227;
import '../../features/reports/domain/repositories/reports_repository.dart'
    as _i808;
import '../../features/reports/domain/usecases/get_sales_report.dart' as _i313;
import '../../features/reports/domain/usecases/get_today_sales_report.dart'
    as _i6;
import '../../features/reports/presentation/bloc/reports_bloc.dart' as _i554;
import '../../features/settings/data/datasources/settings_local_data_source.dart'
    as _i599;
import '../../features/settings/data/datasources/settings_local_data_source_impl.dart'
    as _i162;
import '../../features/settings/data/repositories/settings_repository_impl.dart'
    as _i955;
import '../../features/settings/domain/repositories/settings_repository.dart'
    as _i674;
import '../../features/settings/domain/usecases/get_settings.dart' as _i558;
import '../../features/settings/domain/usecases/reset_settings.dart' as _i189;
import '../../features/settings/domain/usecases/save_settings.dart' as _i550;
import '../../features/settings/presentation/bloc/settings_bloc.dart' as _i585;
import '../printer/printer_service.dart' as _i907;
import '../printer/receipt_builder.dart' as _i144;
import '../router/app_router.dart' as _i81;
import '../utils/invoice_number_generator.dart' as _i598;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i214.Isar>(
      () => registerModule.isar,
      preResolve: true,
    );
    gh.lazySingleton<_i706.Uuid>(() => registerModule.uuid);
    gh.lazySingleton<_i598.InvoiceNumberGenerator>(
      () => registerModule.invoiceNumberGenerator,
    );
    gh.lazySingleton<_i144.ReceiptBuilder>(() => registerModule.receiptBuilder);
    gh.lazySingleton<_i81.AppRouter>(() => _i81.AppRouter());
    gh.lazySingleton<_i77.CalculateTotals>(() => const _i77.CalculateTotals());
    gh.lazySingleton<_i823.ProductLocalDataSource>(
      () => _i27.ProductLocalDataSourceImpl(gh<_i214.Isar>()),
    );
    gh.lazySingleton<_i827.ReportsLocalDataSource>(
      () => _i170.ReportsLocalDataSourceImpl(gh<_i214.Isar>()),
    );
    gh.lazySingleton<_i85.OrderLocalDataSource>(
      () => _i1016.OrderLocalDataSourceImpl(gh<_i214.Isar>()),
    );
    gh.lazySingleton<_i515.ProductImageService>(
      () => _i515.ProductImageService(gh<_i706.Uuid>()),
    );
    gh.lazySingleton<_i599.SettingsLocalDataSource>(
      () => _i162.SettingsLocalDataSourceImpl(gh<_i214.Isar>()),
    );
    gh.lazySingleton<_i390.CategoryLocalDataSource>(
      () => _i578.CategoryLocalDataSourceImpl(gh<_i214.Isar>()),
    );
    gh.lazySingleton<_i907.PrinterService>(
      () => registerModule.printerService(gh<_i144.ReceiptBuilder>()),
    );
    gh.lazySingleton<_i808.ReportsRepository>(
      () => _i227.ReportsRepositoryImpl(gh<_i827.ReportsLocalDataSource>()),
    );
    gh.lazySingleton<_i313.GetSalesReport>(
      () => _i313.GetSalesReport(gh<_i808.ReportsRepository>()),
    );
    gh.lazySingleton<_i674.SettingsRepository>(
      () => _i955.SettingsRepositoryImpl(gh<_i599.SettingsLocalDataSource>()),
    );
    gh.lazySingleton<_i963.ProductRepository>(
      () => _i764.ProductRepositoryImpl(
        gh<_i823.ProductLocalDataSource>(),
        gh<_i706.Uuid>(),
        gh<_i515.ProductImageService>(),
      ),
    );
    gh.lazySingleton<_i6.GetTodaySalesReport>(
      () => _i6.GetTodaySalesReport(gh<_i313.GetSalesReport>()),
    );
    gh.lazySingleton<_i543.OrderRepository>(
      () => _i376.OrderRepositoryImpl(gh<_i85.OrderLocalDataSource>()),
    );
    gh.lazySingleton<_i558.GetSettings>(
      () => _i558.GetSettings(gh<_i674.SettingsRepository>()),
    );
    gh.lazySingleton<_i189.ResetSettings>(
      () => _i189.ResetSettings(gh<_i674.SettingsRepository>()),
    );
    gh.lazySingleton<_i550.SaveSettings>(
      () => _i550.SaveSettings(gh<_i674.SettingsRepository>()),
    );
    gh.lazySingleton<_i266.CategoryRepository>(
      () => _i894.CategoryRepositoryImpl(gh<_i390.CategoryLocalDataSource>()),
    );
    gh.lazySingleton<_i380.AddProduct>(
      () => _i380.AddProduct(gh<_i963.ProductRepository>()),
    );
    gh.lazySingleton<_i803.DeleteProduct>(
      () => _i803.DeleteProduct(gh<_i963.ProductRepository>()),
    );
    gh.lazySingleton<_i699.GetActiveProducts>(
      () => _i699.GetActiveProducts(gh<_i963.ProductRepository>()),
    );
    gh.lazySingleton<_i143.GetProducts>(
      () => _i143.GetProducts(gh<_i963.ProductRepository>()),
    );
    gh.lazySingleton<_i211.ToggleProductAvailability>(
      () => _i211.ToggleProductAvailability(gh<_i963.ProductRepository>()),
    );
    gh.lazySingleton<_i843.ToggleProductStatus>(
      () => _i843.ToggleProductStatus(gh<_i963.ProductRepository>()),
    );
    gh.lazySingleton<_i1073.UpdateProduct>(
      () => _i1073.UpdateProduct(gh<_i963.ProductRepository>()),
    );
    gh.factory<_i554.ReportsBloc>(
      () => _i554.ReportsBloc(getSalesReport: gh<_i313.GetSalesReport>()),
    );
    gh.factory<_i420.AddCategory>(
      () => _i420.AddCategory(gh<_i266.CategoryRepository>()),
    );
    gh.factory<_i660.DeleteCategory>(
      () => _i660.DeleteCategory(gh<_i266.CategoryRepository>()),
    );
    gh.factory<_i469.GetActiveCategories>(
      () => _i469.GetActiveCategories(gh<_i266.CategoryRepository>()),
    );
    gh.factory<_i872.GetCategories>(
      () => _i872.GetCategories(gh<_i266.CategoryRepository>()),
    );
    gh.factory<_i980.SearchCategories>(
      () => _i980.SearchCategories(gh<_i266.CategoryRepository>()),
    );
    gh.factory<_i72.ToggleCategoryStatus>(
      () => _i72.ToggleCategoryStatus(gh<_i266.CategoryRepository>()),
    );
    gh.factory<_i524.UpdateCategory>(
      () => _i524.UpdateCategory(gh<_i266.CategoryRepository>()),
    );
    gh.factory<_i594.CancelOrder>(
      () => _i594.CancelOrder(gh<_i543.OrderRepository>()),
    );
    gh.factory<_i725.CreateOrder>(
      () => _i725.CreateOrder(gh<_i543.OrderRepository>()),
    );
    gh.factory<_i227.DeleteOrder>(
      () => _i227.DeleteOrder(gh<_i543.OrderRepository>()),
    );
    gh.factory<_i43.GetOrderById>(
      () => _i43.GetOrderById(gh<_i543.OrderRepository>()),
    );
    gh.factory<_i941.GetOrders>(
      () => _i941.GetOrders(gh<_i543.OrderRepository>()),
    );
    gh.factory<_i353.GetTodayOrders>(
      () => _i353.GetTodayOrders(gh<_i543.OrderRepository>()),
    );
    gh.factory<_i112.SearchOrders>(
      () => _i112.SearchOrders(gh<_i543.OrderRepository>()),
    );
    gh.factory<_i585.SettingsBloc>(
      () => _i585.SettingsBloc(
        getSettings: gh<_i558.GetSettings>(),
        saveSettings: gh<_i550.SaveSettings>(),
        resetSettings: gh<_i189.ResetSettings>(),
      ),
    );
    gh.factory<_i298.OrderBloc>(
      () => _i298.OrderBloc(
        gh<_i941.GetOrders>(),
        gh<_i353.GetTodayOrders>(),
        gh<_i112.SearchOrders>(),
        gh<_i725.CreateOrder>(),
        gh<_i594.CancelOrder>(),
        gh<_i227.DeleteOrder>(),
      ),
    );
    gh.factory<_i28.ProductBloc>(
      () => _i28.ProductBloc(
        getProducts: gh<_i143.GetProducts>(),
        addProduct: gh<_i380.AddProduct>(),
        updateProduct: gh<_i1073.UpdateProduct>(),
        deleteProduct: gh<_i803.DeleteProduct>(),
        toggleStatus: gh<_i843.ToggleProductStatus>(),
        toggleAvailability: gh<_i211.ToggleProductAvailability>(),
      ),
    );
    gh.lazySingleton<_i511.PosRepository>(
      () => _i84.PosRepositoryImpl(
        gh<_i543.OrderRepository>(),
        gh<_i907.PrinterService>(),
        gh<_i706.Uuid>(),
      ),
    );
    gh.lazySingleton<_i237.CompleteSale>(
      () => _i237.CompleteSale(gh<_i511.PosRepository>()),
    );
    gh.lazySingleton<_i576.PrintOrder>(
      () => _i576.PrintOrder(gh<_i511.PosRepository>()),
    );
    gh.factory<_i80.CategoryBloc>(
      () => _i80.CategoryBloc(
        gh<_i872.GetCategories>(),
        gh<_i420.AddCategory>(),
        gh<_i524.UpdateCategory>(),
        gh<_i72.ToggleCategoryStatus>(),
        gh<_i660.DeleteCategory>(),
      ),
    );
    gh.factory<_i853.PosBloc>(
      () => _i853.PosBloc(
        completeSale: gh<_i237.CompleteSale>(),
        printOrder: gh<_i576.PrintOrder>(),
        calculateTotals: gh<_i77.CalculateTotals>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
