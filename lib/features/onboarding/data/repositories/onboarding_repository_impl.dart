import '../../domain/repositories/onboarding_repository.dart';
import '../datasources/onboarding_local_datasource.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingLocalDataSource dataSource;

  const OnboardingRepositoryImpl(this.dataSource);

  @override
  Future<bool> isDone() => dataSource.load();

  @override
  Future<void> markDone() => dataSource.save(true);

  @override
  Future<void> reset() => dataSource.save(false);
}
