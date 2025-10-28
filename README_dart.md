# Dart 网络数据获取程序

## 说明

此项目包含一个Dart程序，用于异步获取网络数据并将其保存到随机命名的.dart文件中。

## 文件说明

- `network_data_fetcher.dart`: 主程序文件，包含异步函数来获取网络数据并保存到随机命名的.dart文件中
- `pubspec.yaml`: 项目依赖配置文件

## 功能

1. `fetchAndSaveData(String url)` - 异步获取指定URL的数据
2. `generateRandomFileName()` - 生成随机的.dart文件名
3. 将获取的数据保存到随机命名的.dart文件中

## 使用方法

1. 首先确保已安装Dart SDK
2. 安装依赖：
   ```bash
   dart pub get
   ```
3. 运行程序：
   ```bash
   dart network_data_fetcher.dart
   ```

## 代码结构

- 使用`http`包进行网络请求
- 使用`dart:io`和`dart:math`处理文件操作和随机数生成
- 包含错误处理机制
- 主函数演示了如何调用异步函数

## 注意事项

- 需要网络连接来获取数据
- 随机文件名由字母和数字组成，确保唯一性
- 生成的文件会保存在工作目录中

此程序演示了Dart中的异步编程、网络请求和文件操作的最佳实践。