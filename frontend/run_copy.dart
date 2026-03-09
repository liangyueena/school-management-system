import 'dart:io';

void main() {
  try {
    print('Starting script...');
    var src = File(
      'C:\\Users\\dwive\\.gemini\\antigravity\\brain\\4e2ce5a8-932f-4ae5-8c24-6418fc48c8c6\\media__1772210754064.png',
    );
    print('Source exists? \${src.existsSync()}');

    if (src.existsSync()) {
      var dest = File('assets\\icon\\app_icon.png');
      dest.parent.createSync(recursive: true);
      dest.writeAsBytesSync(src.readAsBytesSync());
      print('Written size: \${dest.lengthSync()}');
    }
  } catch (e) {
    print('Error: \$e');
  }
}
