
import 'dart:io';

import 'package:github_status_tester/status_checker.dart';

Future<void> main() async {
  stdout.write('Enter GitHub username: ');

  final username = stdin.readLineSync();

  if (username == null || username.trim().isEmpty) {
    print('Error: Username cannot be empty.');
    return;
  }

  await checkGitHubStatus(username.trim());
}
