import '../models/artist/artist.dart';
import '../models/event/event.dart';

abstract class EventService {

  Future<List<Artist>> getArtists();
  Future<List<Event>> getEvents();
}