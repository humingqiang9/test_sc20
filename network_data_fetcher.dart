import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中的函数
Future<String> fetchNetworkDataAndSave(String url) async {
  try {
    // 使用http包发起网络请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 获取响应内容
      String responseBody = response.body;
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 创建文件并写入数据
      File file = File(randomFileName);
      await file.writeAsString(responseBody);
      
      print('数据已保存到: $randomFileName');
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  var random = Random();
  String randomString = '';
  
  // 生成8位随机字符串
  for (int i = 0; i < 8; i++) {
    int randomInt = random.nextInt(36); // 0-9, a-z 共36个字符
    if (randomInt < 10) {
      randomString += randomInt.toString();
    } else {
      randomString += String.fromCharCode(97 + randomInt - 10); // a-z
    }
  }
  
  return '/workspace/${randomString}.dart';
}

/// 使用示例
void main() async {
  try {
    // 示例：获取一个JSON API的数据
    String fileName = await fetchNetworkDataAndSave('https://httpbin.org/get');
    print('文件保存成功: $fileName');
  } catch (e) {
    print('执行失败: $e');
  }
}