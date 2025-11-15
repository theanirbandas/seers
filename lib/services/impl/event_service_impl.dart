import 'package:injectable/injectable.dart';

import '../../models/artist/artist.dart';
import '../../models/event/event.dart';
import '../../network/network_client.dart';
import '../event_service.dart';

@Injectable(as: EventService)
class EventServiceImpl implements EventService {

  final NetworkClient _networkClient;

  const EventServiceImpl(this._networkClient);
  
  @override
  Future<List<Artist>> getArtists() async {
    final res = await _networkClient.getArtists();
    return res;
  }

  @override
  Future<List<Event>> getEvents() async {
    final res = await _networkClient.getEvents();
    return res;
  }

}