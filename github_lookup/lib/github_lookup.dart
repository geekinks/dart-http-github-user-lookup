
import 'dart:convert';
import 'package:http/http.dart' as http;

const version = '0.0.1';

// Function 1: Fetch GitHub user information
Future<Map<String, dynamic>> getGitHubUser(String username) async {
  final url = Uri.https(
    'api.github.com',
    '/users/$username',
  );

  final response = await http.get(
    url,
    headers: {
      'Accept': 'application/vnd.github+json',
    },
  );

  if (response.statusCode == 200) {
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  throw Exception('GitHub user "$username" not found.');
}

// Function 2: Display GitHub user information
void displayGitHubUser(Map<String, dynamic> user) {
  print('\n========== GitHub User ==========');
  print('Username: ${user['login']}');
  print('Name: ${user['name'] ?? 'Not provided'}');
  print('Bio: ${user['bio'] ?? 'Not provided'}');
  print('Location: ${user['location'] ?? 'Not provided'}');
  print('Repositories: ${user['public_repos']}');
  print('Followers: ${user['followers']}');
  print('Following: ${user['following']}');
  print('Profile: ${user['html_url']}');
  print('================================\n');
}

// Function 3: Coordinate the search process
Future<void> searchGitHubUser(String username) async {
  try {
    print('Searching for GitHub user: $username');
    print('Fetching data...\n');

    final user = await getGitHubUser(username);

    displayGitHubUser(user);
  } catch (error) {
    print('Something went wrong: $error');
  }
}

// Function 4: Display application instructions
void printUsage() {
  print('''
GitHub Lookup CLI

Available commands:

  help
      Display help information.

  version
      Display application version.

  github <username>
      Fetch GitHub user information.

Examples:

  dart run bin/cli.dart github octocat
  dart run bin/cli.dart github torvalds
''');
}
