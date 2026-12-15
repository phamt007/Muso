import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'playlist_model.dart';

class StorageService {
  static const String _key = 'saved_playlists_v2';

  String encode(List<Playlist> playlists) =>
      const JsonEncoder.withIndent('  ').convert(playlists.map((p) => p.toJson()).toList());

  List<Playlist> decode(String source) {
    final List<dynamic> decoded = jsonDecode(source);
    return decoded.map((item) => Playlist.fromJson(item as Map<String, dynamic>)).toList();
  }

  Future<void> savePlaylists(List<Playlist> playlists) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(playlists.map((p) => p.toJson()).toList()));
  }

  Future<List<Playlist>> loadPlaylists() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(_key);
    if (jsonString == null || jsonString.isEmpty) return [];
    return decode(jsonString);
  }
}
