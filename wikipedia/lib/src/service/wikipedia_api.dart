
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/search_results.dart';
import '../model/summary.dart';

class WikipediaApi {
  WikipediaApi({http.Client? client})
      : _client = client ?? http.Client();

  final http.Client _client;

  static const String _apiHost = 'en.wikipedia.org';

  /// Searches Wikipedia articles using the MediaWiki OpenSearch API.
  Future<SearchResults> search(
    String query, {
    int limit = 10,
  }) async {
    if (query.trim().isEmpty) {
      throw ArgumentError('Search query cannot be empty.');
    }

    if (limit < 1 || limit > 50) {
      throw ArgumentError('Search limit must be between 1 and 50.');
    }

    final uri = Uri.https(
      _apiHost,
      '/w/api.php',
      {
        'action': 'opensearch',
        'search': query.trim(),
        'limit': limit.toString(),
        'namespace': '0',
        'format': 'json',
      },
    );

    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw http.ClientException(
        'Wikipedia search failed: HTTP ${response.statusCode}',
        uri,
      );
    }

    final decoded = jsonDecode(response.body);

    if (decoded is! List<Object?>) {
      throw const FormatException(
        'Invalid Wikipedia search response.',
      );
    }

    return SearchResults.fromJson(decoded);
  }

  /// Retrieves an article summary using the Wikipedia REST API.
  Future<Summary> getSummary(String title) async {
    if (title.trim().isEmpty) {
      throw ArgumentError('Article title cannot be empty.');
    }

    final encodedTitle = Uri.encodeComponent(
      title.trim().replaceAll(' ', '_'),
    );

    final uri = Uri.https(
      _apiHost,
      '/api/rest_v1/page/summary/$encodedTitle',
    );

    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw http.ClientException(
        'Wikipedia summary request failed: HTTP ${response.statusCode}',
        uri,
      );
    }

    final decoded = jsonDecode(response.body);

    if (decoded is! Map<String, dynamic>) {
      throw const FormatException(
        'Invalid Wikipedia summary response.',
      );
    }

    return Summary.fromJson(decoded);
  }

  /// Releases the HTTP client when it is no longer needed.
  void close() {
    _client.close();
  }
}
