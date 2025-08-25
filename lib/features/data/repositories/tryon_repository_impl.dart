import '../../domain/repositories/tryon_repository.dart';
import '../services/ailab_service.dart';

class TryOnRepositoryImpl implements TryOnRepository {
  final AILabService _ailabService;

  TryOnRepositoryImpl(this._ailabService);

  @override
  Future<String> createTask({
    required String imagePath,
    required String hairStyle,
    String? color,
  }) async {
    return await _ailabService.createTask(
      imagePath: imagePath,
      hairStyle: hairStyle,
      color: color,
    );
  }

  @override
  Future<List<String>> queryResult(String taskId) async {
    return await _ailabService.queryResult(taskId);
  }
}
