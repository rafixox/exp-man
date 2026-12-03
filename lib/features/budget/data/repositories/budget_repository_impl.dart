import '../../domain/repositories/budget_repository.dart';
import '../datasources/budget_local_datasource.dart';

class BudgetRepositoryImpl implements BudgetRepository {
  final BudgetLocalDataSource dataSource;

  const BudgetRepositoryImpl(this.dataSource);

  @override
  Future<double> getBudget() => dataSource.load();

  @override
  Future<void> setBudget(double value) => dataSource.save(value);
}
