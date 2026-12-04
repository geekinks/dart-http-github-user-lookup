
import 'package:http/http.dart' as http;

Future<void> checkGitHubStatus(String username) async {
  final url = Uri.https(
    'api.github.com',
    '/users/$username',
  );

  try {
    print('Checking GitHub user: $username');
    print('Please wait...\n');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      print('200 - OK');
      print('The GitHub user was found successfully.');
    } else if (response.statusCode == 301) {
      print('301 - Moved Permanently');
      print('The requested resource has moved to another URL.');
    } else if (response.statusCode == 304) {
      print('304 - Not Modified');
      print('The resource has not changed.');
    } else if (response.statusCode == 400) {
      print('400 - Bad Request');
      print('The request sent to GitHub is invalid.');
    } else if (response.statusCode == 401) {
      print('401 - Unauthorized');
      print('Authentication is required.');
    } else if (response.statusCode == 403) {
      print('403 - Forbidden');
      print('Access is forbidden. You may have exceeded the API rate limit.');
    } else if (response.statusCode == 404) {
      print('404 - Not Found');
      print('The GitHub user does not exist.');
    } else if (response.statusCode == 429) {
      print('429 - Too Many Requests');
      print('Too many requests have been sent.');
    } else if (response.statusCode >= 500 &&
        response.statusCode < 600) {
      print('${response.statusCode} - Server Error');
      print('GitHub is experiencing a server problem.');
    } else {
      print('${response.statusCode} - Unknown Status');
      print('An unexpected response was received.');
    }
  } catch (error) {
    print('Network or connection error: $error');
  }
}
