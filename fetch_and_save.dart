import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveData(String url) async {
  try {
    // 使用 http 包获取网络数据
    http.Response response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      throw Exception('Failed to load data: ${response.statusCode}');
    }

    // 获取响应数据
    String responseBody = response.body;

    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据保存到随机命名的.dart文件中
    File file = File('/workspace/$randomFileName.dart');
    await file.writeAsString(responseBody);
    
    print('数据已保存到: $randomFileName.dart');
    return randomFileName;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = '';
  
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return randomString;
}

void main() async {
  // 示例：获取一个公开的API数据并保存
  try {
    // 使用一个示例API来演示功能
    String apiUrl = 'https://httpbin.org/json';
    String fileName = await fetchAndSaveData(apiUrl);
    print('成功获取数据并保存到文件: $fileName.dart');
  } catch (e) {
    print('执行失败: $e');
  }
}