// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'money_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$moneyDataHash() => r'0aa89a672920ec1520233f848c119bed5351e611';

/// See also [moneyData].
@ProviderFor(moneyData)
final moneyDataProvider = AutoDisposeProvider<ContractMoney>.internal(
  moneyData,
  name: r'moneyDataProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$moneyDataHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MoneyDataRef = AutoDisposeProviderRef<ContractMoney>;
String _$favoriteSymbolsHash() => r'e4a5b98790ecab25b6fcdc8e55856c8015c7185a';

/// See also [FavoriteSymbols].
@ProviderFor(FavoriteSymbols)
final favoriteSymbolsProvider =
    AutoDisposeNotifierProvider<FavoriteSymbols, List<String>>.internal(
      FavoriteSymbols.new,
      name: r'favoriteSymbolsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$favoriteSymbolsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$FavoriteSymbols = AutoDisposeNotifier<List<String>>;
String _$dataProviderHash() => r'27ed50846941cc764e71138eee5661a59ed43f8b';

/// See also [DataProvider].
@ProviderFor(DataProvider)
final dataProviderProvider =
    AutoDisposeAsyncNotifierProvider<DataProvider, List<MoneyEntity>>.internal(
      DataProvider.new,
      name: r'dataProviderProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$dataProviderHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$DataProvider = AutoDisposeAsyncNotifier<List<MoneyEntity>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
