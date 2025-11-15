import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/artist/artist.dart';
import '../models/event/event.dart';

part 'network_client.g.dart';

@RestApi(baseUrl: 'https://69186d9721a9635948700164.mockapi.io')
abstract class NetworkClient {

  factory NetworkClient(Dio dio, {String baseUrl}) = _NetworkClient;

  @GET('/artists')
  Future<List<Artist>> getArtists();

  @GET('/events')
  Future<List<Event>> getEvents();
}