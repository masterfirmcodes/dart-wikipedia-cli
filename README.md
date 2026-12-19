
Dart Wikipedia CLI

A modular Dart command-line application that integrates with the Wikipedia API to search for articles and retrieve article summaries.

The project demonstrates Dart package development, workspace management, asynchronous programming, HTTP communication, JSON serialization and deserialization, command-line argument parsing, and automated testing.

Features

- Search Wikipedia articles using keywords or phrases.
- Retrieve article summaries from Wikipedia.
- Display article titles, descriptions, extracts, and URLs.
- Custom command execution framework.
- Modular architecture using Dart workspace packages.
- Asynchronous HTTP requests.
- Input validation and exception handling.
- Automated unit tests using mocked HTTP responses.

Technology Stack

- Dart
- Dart HTTP package
- Wikipedia OpenSearch API
- Wikipedia REST API
- JSON
- Dart Test
- Git and GitHub

Project Structure

```text
dartproject/
│
├── cli/
│   ├── bin/
│   │   └── cli.dart
│   ├── lib/
│   │   └── src/
│   │       └── commands/
│   │           ├── search_command.dart
│   │           └── summary_command.dart
│   └── test/
│
├── command_runner/
│   ├── lib/
│   ├── example/
│   └── test/
│
├── wikipedia/
│   ├── bin/
│   ├── lib/
│   │   └── src/
│   │       ├── model/
│   │       └── service/
│   └── test/
│
├── pubspec.yaml
├── pubspec.lock
├── .gitignore
└── README.md
```

Architecture

The application is organised into three packages:

1. CLI

Provides the main application entry point and registers the available commands.

2. Command Runner

Provides a reusable command execution framework responsible for command registration, argument parsing, help information, and command execution.

3. Wikipedia

Handles communication with Wikipedia APIs and provides Dart models for processing search results and article summaries.

Getting Started

 Requirements

- Dart SDK 3.12 or later.
- Internet connection for live Wikipedia API requests.

Install dependencies

Clone the repository and navigate into the project directory.

```bash
dart pub get
```

Run the application

Navigate to the `cli` package:

```bash
cd cli
```

Display available commands:

```bash
dart run bin/cli.dart help
```

Search Wikipedia

```bash
dart run bin/cli.dart search dart
```

Search using a phrase:

```bash
dart run bin/cli.dart search "dart programming language"
```

Retrieve an article summary

```bash
dart run bin/cli.dart summary "Dart (programming language)"
```

Testing

Run the tests separately for each package.

```bash
cd cli
dart test

cd ../command_runner
dart test

cd ../wikipedia
dart test
```

Run static analysis from the workspace root:

```bash
dart analyze
```

 API Integration

The application integrates with:

- Wikipedia OpenSearch API for article searches.
- Wikipedia REST API for article summaries.

The application retrieves JSON responses and converts them into structured Dart objects.

 Skills Demonstrated

- Dart programming and package development.
- Modular software architecture.
- Object-oriented programming.
- Asynchronous programming with Futures.
- REST API integration.
- HTTP request handling.
- JSON data processing.
- Command-line application development.
- Exception handling and input validation.
- Unit testing and mock HTTP clients.
- Dart workspace and dependency management.

License

This project is available for educational and portfolio demonstration purposes.
