import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:wikipedia/src/service/wikipedia_api.dart';

void main() {
  group('WikipediaApi', () {
    late String searchJson;
    late String summaryJson;

    setUp(() async {
      searchJson = await File(
        'test/test_data/open_search_response.json',
      ).readAsString();

      summaryJson = await File(
        'test/test_data/dart_lang_summary.json',
      ).readAsString();
    });

    test('search returns Wikipedia search results', () async {
      final client = MockClient((request) async {
        expect(request.url.host, 'en.wikipedia.org');
        expect(request.url.queryParameters['action'], 'opensearch');
        expect(request.url.queryParameters['search'], 'dart');

        return http.Response(searchJson, 200);
      });

      final api = WikipediaApi(client: client);

      final results = await api.search('dart');

      expect(results.searchTerm, 'dart');
      expect(results.results.length, 10);
      expect(results.results.first.title, 'Dart');

      api.close();
    });

    test('getSummary returns an article summary', () async {
      final client = MockClient((request) async {
        expect(request.url.host, 'en.wikipedia.org');
        expect(
          request.url.path,
          contains('/api/rest_v1/page/summary/'),
        );

        return http.Response(summaryJson, 200);
      });

      final api = WikipediaApi(client: client);

      final summary = await api.getSummary(
        'Dart (programming language)',
      );

      expect(
        summary.titles.canonical,
        'Dart_(programming_language)',
      );
      expect(summary.description, 'Programming language');

      api.close();
    });

    test('search rejects an empty query', () async {
      final api = WikipediaApi(
        client: MockClient((request) async {
          return http.Response('{}', 200);
        }),
      );

      expect(
        () => api.search('   '),
        throwsArgumentError,
      );

      api.close();
    });

    test('getSummary rejects an empty title', () async {
      final api = WikipediaApi(
        client: MockClient((request) async {
          return http.Response('{}', 200);
        }),
      );

      expect(
        () => api.getSummary('   '),
        throwsArgumentError,
      );

      api.close();
    });

    test('search handles HTTP errors', () async {
      final api = WikipediaApi(
        client: MockClient((request) async {
          return http.Response('Server error', 500);
        }),
      );

      expect(
        () => api.search('dart'),
        throwsA(isA<http.ClientException>()),
      );

      api.close();
    });

    test('getSummary handles HTTP errors', () async {
      final api = WikipediaApi(
        client: MockClient((request) async {
          return http.Response('Not found', 404);
        }),
      );

      expect(
        () => api.getSummary('Unknown article'),
        throwsA(isA<http.ClientException>()),
      );

      api.close();
    });
  });
}
