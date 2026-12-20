Dart Wikipedia CLI

Dart CI (https://github.com/masterfirmcodes/dart-wikipedia-cli/actions/workflows/dart.yml/badge.svg)](https://github.com/masterfirmcodes/dart-wikipedia-cli/actions/workflows/dart.yml)

A modular command-line application built with Dart that integrates with Wikipedia APIs to search for articles and retrieve article summaries.

This project demonstrates modular Dart development, workspace package management, asynchronous programming, REST API integration, JSON processing, command-line architecture and automated testing.

Features

- Search Wikipedia articles using keywords or phrases.
- Retrieve summaries of Wikipedia articles.
- Display article titles, descriptions, extracts and URLs.
- Custom reusable command execution framework.
- Modular architecture using Dart workspace packages.
- Asynchronous HTTP communication.
- Input validation and exception handling.
- Automated unit tests using mocked HTTP responses.
- Continuous integration with GitHub Actions.

Technology Stack

| Technology | Purpose |


| Dart | Application development |
| Dart HTTP | HTTP communication |
| Wikipedia OpenSearch API | Article searching |
| Wikipedia REST API | Article summaries |
| JSON | API response processing |
| Dart Test | Automated testing |
| Git and GitHub | Version control and collaboration |
| GitHub Actions | Continuous integration |

Project Architecture

The project is organised into three independent Dart packages that work together.


flowchart TD
    USER["User / Terminal"]
    CLI["CLI Package<br/>Application entry point"]
    RUNNER["Command Runner Package Command registration and argument parsing"]
    SEARCH["Search Command"]
    SUMMARY["Summary Command"]
    HELP["Help Command"]
    WIKI["Wikipedia Package API client and data models"]
    OPEN["Wikipedia OpenSearch API"]
    REST["Wikipedia REST API"]

    USER --> CLI
    CLI --> RUNNER
    RUNNER --> SEARCH
    RUNNER --> SUMMARY
    RUNNER --> HELP
    SEARCH --> WIKI
    SUMMARY --> WIKI
    WIKI --> OPEN
    WIKI --> REST
    OPEN --> WIKI
    REST --> WIKI
    WIKI --> CLI
    CLI --> USER



Package Responsibilities

1. CLI Package

Provides the main application entry point and registers the available commands:

- `help`
- `search`
- `summary`

2. Command Runner Package

Provides a reusable command execution framework responsible for:

- Command registration.
- Command-line argument parsing.
- Help information.
- Command execution.
- Argument validation.

3. Wikipedia Package

Handles communication with Wikipedia APIs and provides Dart models for processing search results and article summaries.


Project Structure


dartproject/
|
|-- cli/
|   |-- bin/
|   |   |-- cli.dart
|   |-- lib/
|   |   |-- src/
|   |       |-- commands/
|   |           |-- search_command.dart
|   |           |-- summary_command.dart
|   |-- test/
|
|-- command_runner/
|   |-- lib/
|   |-- example/
|   |-- test/
|
|-- wikipedia/
|   |-- bin/
|   |-- lib/
|   |   |-- src/
|   |       |-- model/
|   |       |-- service/
|   |-- test/
|
|-- .github/
|   |-- workflows/
|       |-- dart.yml
|
|-- pubspec.yaml
|-- pubspec.lock
|-- .gitignore
|-- README.md
```

Getting Started

Requirements

- Dart SDK 3.12 or later.
- Internet connection for live Wikipedia API requests.
- Git.

1. Clone the repository

bash
git clone https://github.com/masterfirmcodes/dart-wikipedia-cli.git
cd dart-wikipedia-cli


2. Install dependencies

From the workspace root, run:

bash
dart pub get


3. Run the application

Navigate to the CLI package:

bash
cd cli


4. Display available commands

bash
dart run bin/cli.dart help


Expected output:

text
Usage: dart bin/cli.dart <command> [commandArg?] [...options?]
help:  Prints usage information to the command line.
search:  Search Wikipedia articles.
summary:  Retrieve a Wikipedia article summary.


Usage Examples

Search Wikipedia

Search using a keyword:

bash
dart run bin/cli.dart search dart


Search using a phrase:

bash
dart run bin/cli.dart search "dart programming language"


The search command returns matching article titles and their Wikipedia URLs.

Retrieve an Article Summary

bash
dart run bin/cli.dart summary "Dart (programming language)"



The summary command retrieves the article's display title, description, extract and URL.


Terminal Demonstrations

The following screenshots demonstrate the application running successfully from the terminal.

Application Help

Displays the available CLI commands.

CLI Help (screenshots/cli-help.png)

Wikipedia Article Search

Demonstrates searching Wikipedia and displaying matching article titles and URLs.

![Wikipedia Search](screenshots/wikipedia-search.png)

Wikipedia Article Summary

Demonstrates retrieving an article summary from Wikipedia.

Wikipedia Summary (screenshots/wikipedia-summary.png)

Testing

The project contains automated tests across all three packages.

Run the tests individually from the workspace root:

CLI Package

bash
cd cli
dart test


Command Runner Package

bash
cd ../command_runner
dart test


Wikipedia Package

bash
cd ../wikipedia
dart test


Static Analysis

From the workspace root:

bash
dart analyze


Continuous Integration

This repository uses **GitHub Actions** to automatically validate code whenever changes are pushed to the `main` branch or a pull request targets `main`.

The CI workflow performs the following operations:

1. Checks out the repository.
2. Sets up the stable Dart SDK.
3. Installs workspace dependencies.
4. Runs Dart static analysis.
5. Tests the CLI package.
6. Tests the Command Runner package.
7. Tests the Wikipedia package.

Workflow file: `.github/workflows/dart.yml`

[View GitHub Actions workflow runs](https://github.com/masterfirmcodes/dart-wikipedia-cli/actions)

API Integration

The application integrates with:

- Wikipedia OpenSearch API:** Used to search for articles.
- Wikipedia REST API:** Used to retrieve article summaries.

API responses are received in JSON format and converted into structured Dart objects.

Skills Demonstrated

- Dart programming and package development.
- Modular software architecture.
- Object-oriented programming.
- Asynchronous programming with Futures.
- REST API integration.
- HTTP request handling.
- JSON serialization and deserialization.
- Command-line application development.
- Exception handling and input validation.
- Unit testing and mock HTTP clients.
- Dart workspace and dependency management.
- Git and GitHub workflows.
- Continuous integration with GitHub Actions.

License

This project is available for educational and portfolio demonstration purposes.