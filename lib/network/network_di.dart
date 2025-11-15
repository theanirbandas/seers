import 'package:injectable/injectable.dart';

import 'dio_provider.dart';
import 'network_client.dart';

@module
abstract class NetworkDi {

  @lazySingleton
  DioProvider get dioProvider => DioProvider();

  @lazySingleton
  NetworkClient get networkClient => NetworkClient(dioProvider.instance);
}