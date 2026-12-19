
import 'package:command_runner/command_runner.dart';
import 'package:wikipedia/wikipedia.dart';

import 'package:cli/src/commands/search_command.dart';
import 'package:cli/src/commands/summary_command.dart';

const version = '1.0.0';

Future<void> main(List<String> arguments) async {
  final api = WikipediaApi();

  try {
    final commandRunner = CommandRunner(
      onOutput: (String output) async {
        await write(output);
      },
      onError: (Object error) {
        if (error is Error) {
          throw error;
        }
        if (error is Exception) {
          print(error);
        }
      },
    )
      ..addCommand(HelpCommand())
      ..addCommand(SearchCommand(api))
      ..addCommand(SummaryCommand(api));

    await commandRunner.run(arguments);
  } finally {
    api.close();
  }
}
