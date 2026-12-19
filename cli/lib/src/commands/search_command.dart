
import 'package:command_runner/command_runner.dart';
import 'package:wikipedia/wikipedia.dart';

class SearchCommand extends Command {
  SearchCommand(this.api);

  final WikipediaApi api;

  @override
  String get name => 'search';

  @override
  String get description => 'Search Wikipedia articles.';

  @override
  String? get help => 'Search Wikipedia using a keyword or phrase.';

  @override
  bool get requiresArgument => true;

  @override
  Future<String> run(ArgResults args) async {
    final query = args.commandArg;

    if (query == null || query.trim().isEmpty) {
      throw ArgumentError('Please provide a search term.');
    }

    final results = await api.search(query);

    if (results.results.isEmpty) {
      return 'No Wikipedia articles found for "$query".';
    }

    final output = StringBuffer();
    output.writeln('Wikipedia search results for "$query":');
    output.writeln();

    for (var i = 0; i < results.results.length; i++) {
      final result = results.results[i];

      output.writeln('${i + 1}. ${result.title}');
      output.writeln('   ${result.url}');
    }

    return output.toString();
  }
}
