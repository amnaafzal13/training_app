import 'package:dio/dio.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

void main() async {
  print('Testing packages...');
  
  try {
    // Test Dio
    final dio = Dio();
    print('✅ Dio package loaded: ${dio.runtimeType}');
    
    // Test HTML parsing
    final document = html_parser.parse('<html><body>Test</body></html>');
    print('✅ HTML package loaded: ${document.body?.text}');
    
    // Test secure storage
    const secureStorage = FlutterSecureStorage();
    // Test writing/reading
    await secureStorage.write(key: 'test', value: 'test_value');
    final value = await secureStorage.read(key: 'test');
    await secureStorage.delete(key: 'test');
    print('✅ Secure storage package loaded (read/write test: $value)');
    
    // Test HTTP
    final client = http.Client();
    print('✅ HTTP package loaded');
    
    print('All packages loaded successfully!');
  } catch (e) {
    print('❌ Error: $e');
  }
}