
import 'package:command_runner/command_runner.dart';
import 'package:wikipedia/wikipedia.dart';

class SummaryCommand extends Command {
  SummaryCommand(this.api);

  final WikipediaApi api;

  @override
  String get name => 'summary';

  @override
  String get description => 'Retrieve a Wikipedia article summary.';

  @override
  String? get help => 'Displays the description and extract of an article.';

  @override
  bool get requiresArgument => true;

  @override
  Future<String> run(ArgResults args) async {
    final title = args.commandArg;

    if (title == null || title.trim().isEmpty) {
      throw ArgumentError('Please provide an article title.');
    }

    final summary = await api.getSummary(title);

    final output = StringBuffer();

    output.writeln(summary.titles.display);
    output.writeln();

    output.writeln(
      summary.description ?? 'No description available.',
    );

    output.writeln();
    output.writeln(summary.extract);
    output.writeln();

    output.writeln(
      'Wikipedia: ${summary.url ?? 'URL unavailable'}',
    );

    return output.toString();
  }
}
