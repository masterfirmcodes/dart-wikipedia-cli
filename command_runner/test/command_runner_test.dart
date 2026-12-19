
import 'package:command_runner/command_runner.dart';
import 'package:test/test.dart';

class TestCommand extends Command {
  @override
  String get name => 'test';

  @override
  String get description => 'A test command';

  @override
  Future<String> run(ArgResults args) async {
    return 'Command executed successfully';
  }
}

void main() {
  group('CommandRunner', () {
    late CommandRunner runner;

    setUp(() {
      runner = CommandRunner();
      runner.addCommand(TestCommand());
    });

    test('registers a command', () {
      expect(runner.commands.length, 1);
      expect(runner.commands.first.name, 'test');
    });

    test('parses a registered command', () {
      final results = runner.parse(['test']);

      expect(results.command?.name, 'test');
    });

    test('rejects an unknown command', () {
      expect(
        () => runner.parse(['unknown']),
        throwsA(isA<ArgumentException>()),
      );
    });

    test('executes a registered command', () async {
      String? output;

      final commandRunner = CommandRunner(
        onOutput: (value) {
          output = value;
        },
      )..addCommand(TestCommand());

      await commandRunner.run(['test']);

      expect(output, 'Command executed successfully');
    });
  });
}
