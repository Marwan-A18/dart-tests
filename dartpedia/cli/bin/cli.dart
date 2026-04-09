import 'dart:io';
const version = '0.0.1';
void main(List<String> arguments) {
  if(arguments.isEmpty || arguments.first == 'help'){
    printUsage();
  }
  else if(arguments.first == 'version'){
    print('Dartpedia CLI version $version');
  }
  else if(arguments.first == 'search'){
    final inputArgs = arguments.length>1 ? arguments.sublist(1) : null;
    searchWiki(inputArgs);
  }
  else{
    printUsage(); 
  }
}

void printUsage(){
  print("The following commands are available: 'help', 'version', 'search <ARTICLE TITLE>'");
}

void searchWiki(List<String>? arguments){
  final String articleTitle;
  if(arguments == null || arguments.isEmpty){
    print('Please provide an article title!');
    articleTitle = stdin.readLineSync() ?? '';
  }
  else{
    articleTitle = arguments.join(' ');
  }

  print('Searching for articles with title: $articleTitle, Please wait ....');
  print('Found it! (I really didn\'t)');
  print('Pretend this is the article about "$articleTitle!"');
}
