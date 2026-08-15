import 'package:flutter_training_project/data/datasource/money_data_source.dart';
import 'package:flutter_training_project/data/money_model.dart';
import 'package:flutter_training_project/domain/contract_money.dart';
import 'package:flutter_training_project/domain/money_entity.dart';

class MoneyRepositoryImpl implements ContractMoney {
  final MoneyDataSource moneyDataSource;

  MoneyRepositoryImpl({required this.moneyDataSource});

  @override
  Future<List<MoneyEntity>> getAllMoney() async {
    try {
      final List<MoneyModel> models = await moneyDataSource.getAllMoneys();
      return models.map((model) => MoneyEntity(
        code: model.code,
         name: model.name,
          rate: model.rate,
           date: model.date
           )).toList();
    } catch (e) {
      throw Exception('Repository xatoligi zagruzka paytida $e');
    }
  } 
}