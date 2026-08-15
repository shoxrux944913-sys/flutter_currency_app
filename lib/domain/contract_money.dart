import 'package:flutter_training_project/domain/money_entity.dart';

abstract class ContractMoney {
  Future<List<MoneyEntity>> getAllMoney();
}

