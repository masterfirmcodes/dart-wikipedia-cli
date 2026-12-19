import 'package:wikipedia/wikipedia.dart';

Future<void> main(List<String> arguments) async {
  if (arguments.isEmpty) {
    print('Wikipedia CLI');
    print('');
    print('Usage:');
    print('  dart run bin/wikipedia.dart search <query>');
    print('  dart run bin/wikipedia.dart summary <article title>');
    return;
  }

  final api = WikipediaApi();

  try {
    final command = arguments.first.toLowerCase();
    final input = arguments.skip(1).join(' ').trim();

    if (input.isEmpty) {
      print('Please provide a search query or article title.');
      return;
    }

    switch (command) {
      case 'search':
        final results = await api.search(input);

        if (results.results.isEmpty) {
          print('No articles found for "$input".');
          return;
        }

        print('Search results for "$input":');

        for (var i = 0; i < results.results.length; i++) {
          final result = results.results[i];
          print('${i + 1}. ${result.title}');
          print('   ${result.url}');
        }

      case 'summary':
        final summary = await api.getSummary(input);

        print(summary.titles.display);
        print('');
        print(summary.description ?? 'No description available.');
        print('');
        print(summary.extract);
        print('');
        print('Wikipedia: ${summary.url ?? 'URL unavailable'}');

      default:
        print('Unknown command: $command');
        print('Use "search" or "summary".');
    }
  } catch (error) {
    print('Error: $error');
  } finally {
    api.close();
  }
}
