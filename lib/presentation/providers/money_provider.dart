import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_training_project/domain/contract_money.dart';
import 'package:flutter_training_project/domain/money_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'storage_service.dart';

part 'money_provider.g.dart';

final bottomNavIndexProvider = StateProvider<int>((ref) => 0);

final appLanguageProvider = StateProvider<String>((ref) {
  return StorageService.getLanguage();
});

final isDarkModeProvider = StateProvider<bool>((ref) {
  return StorageService.getTheme();
});


// yulduzchalar uchun NotifierProvider sinxronniy operetivniy xotira bilan ishlidi
@riverpod
class FavoriteSymbols extends _$FavoriteSymbols {
  @override
  List<String> build() {
    return ['USD', 'EUR', 'RUB']; 
  }

  void toggleFavorite(String symbol) {
    if (state.contains(symbol)) {
      state = state.where((element) => element != symbol).toList();
    } else {
      state = [...state, symbol];
    }
  }
}

// internetdan danniy uchun AsyncNotifierProvider 
@riverpod
ContractMoney moneyData(MoneyDataRef ref) {
  throw UnimplementedError();
}

@riverpod
class DataProvider extends _$DataProvider {

  @override
 Future<List<MoneyEntity>> build() async {
  final repository = ref.watch(moneyDataProvider);

  return repository.getAllMoney();
 }
}