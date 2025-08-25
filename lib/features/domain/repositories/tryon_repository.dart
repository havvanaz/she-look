

abstract class TryOnRepository {
  Future<String> createTask({
    required String imagePath,
    required String hairStyle,
    String? color,
  });
  Future<List<String>> queryResult(String taskId);
}
