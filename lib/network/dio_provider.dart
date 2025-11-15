import 'package:dio/dio.dart';

class DioProvider {

  late final Dio instance;

  DioProvider() {
    init();
  }

  void init() {
    final options = BaseOptions(
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      validateStatus: (int? status) => true,
    );

    instance = Dio(options);
  }
}