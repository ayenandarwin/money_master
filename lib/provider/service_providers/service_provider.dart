import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:money_manager_app/domain/models/expanse_data_model.dart';
import 'package:money_manager_app/domain/models/income_data_model.dart' hide Provider;
import 'package:money_manager_app/provider/category_providers/categories_provider.dart';
import 'package:money_manager_app/provider/income_expanse_providers/income_expanse_provider.dart';
import 'package:money_manager_app/provider/income_list_provider/income_list_provider.dart';
import 'package:money_manager_app/provider/profile_providers/profile_provider.dart';
import 'package:money_manager_app/provider/providers_item_providers/provider_items_provider.dart';
import 'package:money_manager_app/provider/transaction_providers/transaction_data_provider.dart';

import '../../data/repository/auth_repo.dart';
import '../../data/repository/categories_repo.dart';
import '../../data/repository/income_expanse_repo/income_expanse_repo.dart';
import '../../data/repository/profile_repo.dart';
import '../../data/repository/provider_repo.dart';
import '../../data/repository/transaction_repo.dart';
import '../../domain/state/api_state.dart';
import '../../domain/state/infinite_state.dart';
import '../auth_providers/auth_provider.dart';
import '../detail_providers/expanse_detail_provider.dart';
import '../detail_providers/income_detail_provider.dart';
import '../expanse_list_provider/expanse_list_provider.dart';

final authProviderService = StateNotifierProvider<AuthProvider, ApiState>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthProvider(repository);
});

final transactionProviderService = StateNotifierProvider<TransactionDataProvider, ApiState>((ref) {
  final repository = ref.watch(transactionRepositoryProvider);
  return TransactionDataProvider(repository);
});

final categoriesProviderService = StateNotifierProvider<CategoriesProvider, ApiState>((ref) {
  final repository = ref.watch(categoriesRepositoryProvider);
  return CategoriesProvider(repository);
});

final providerItemsProviderService = StateNotifierProvider<ProviderItemsProvider, ApiState>((ref) {
  final repository = ref.watch(providersRepositoryProvider);
  return ProviderItemsProvider(repository);
});

final incomeExpanseProviderService = StateNotifierProvider<IncomeExpanseProvider, ApiState>((ref) {
  final repository = ref.watch(incomeExpanseRepositoryProvider);
  return IncomeExpanseProvider(repository);
});

final profileProviderService = StateNotifierProvider<ProfileProvider, ApiState>((ref) {
  final repository = ref.watch(profileRepositoryProvider);
  return ProfileProvider(repository);
});

final incomeListProviderService =
    StateNotifierProvider<IncomeListProvider, InfiniteState<IncomeData>>((ref) {
      final incomeListRepo = ref.watch(incomeExpanseRepositoryProvider);
      return IncomeListProvider(incomeListRepo);
    });

final expanseListProviderService =
    StateNotifierProvider<ExpanseListProvider, InfiniteState<ExpanseData>>((ref) {
      final expanseListRepo = ref.watch(incomeExpanseRepositoryProvider);
      return ExpanseListProvider(expanseListRepo);
    });

final expandDetailProviderService = StateNotifierProvider<ExpanseDetailProvider, ApiState>((ref) {
  final repository = ref.watch(incomeExpanseRepositoryProvider);
  return ExpanseDetailProvider(repository);
});

final incomeDetailProviderService = StateNotifierProvider<IncomeDetailProvider, ApiState>((ref) {
  final repository = ref.watch(incomeExpanseRepositoryProvider);
  return IncomeDetailProvider(repository);
});
