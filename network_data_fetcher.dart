import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
/// [url] - 要获取数据的网络地址
/// [directory] - 保存文件的目录路径，默认为当前目录
/// 返回保存的文件路径
Future<String> fetchAndSaveNetworkData(String url, {String directory = '.'}) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 创建请求头
    Map<String, String> headers = {
      'User-Agent': 'Dart Network Data Fetcher',
      'Accept': 'application/json',
    };
    
    // 发送HTTP GET请求
    final response = await http.get(Uri.parse(url), headers: headers);
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '$directory/$randomFileName.dart';
      
      // 将数据写入文件
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('数据已成功保存到: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  StringBuffer stringBuffer = StringBuffer();
  for (int i = 0; i < 10; i++) {
    stringBuffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return stringBuffer.toString();
}

// 示例使用
void main() async {
  // 示例：获取一个公开的JSON文件
  String url = 'https://raw.githubusercontent.com/dwyl/english-words/master/words_dictionary.json';
  
  try {
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('文件保存成功: $savedFilePath');
    
    // 验证文件内容
    File file = File(savedFilePath);
    String content = await file.readAsString();
    print('文件大小: ${content.length} 字符');
    print('前100个字符预览: ${content.substring(0, (content.length > 100) ? 100 : content.length)}...');
  } catch (e) {
    print('执行失败: $e');
  }
}