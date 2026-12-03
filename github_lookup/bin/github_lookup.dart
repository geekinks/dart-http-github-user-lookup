
import 'package:github_lookup/github_lookup.dart';

Future<void> main(List<String> arguments) async {
  if (arguments.isEmpty || arguments.first == 'help') {
    printUsage();
  } else if (arguments.first == 'version') {
    print('GitHub Lookup CLI version $version');
  } else if (arguments.first == 'github') {
    if (arguments.length < 2) {
      print('Please provide a GitHub username.');
      return;
    }

    final username = arguments[1];

    await searchGitHubUser(username);
  } else {
    printUsage();
  }
}
