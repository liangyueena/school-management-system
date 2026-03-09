import 'dart:io';

void main() {
  Directory('assets/icon').createSync(recursive: true);
  File(
    'C:\\Users\\dwive\\.gemini\\antigravity\\brain\\4e2ce5a8-932f-4ae5-8c24-6418fc48c8c6\\media__1772210754064.png',
  ).copySync('assets/icon/app_icon.png');
  print('Done copying icon.');
}
