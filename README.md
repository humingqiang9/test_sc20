# Dart网络数据获取程序

这个Dart程序演示了如何使用异步函数获取网络数据并将其保存到随机命名的.dart文件中。

## 功能

- 异步获取指定URL的网络数据
- 生成随机文件名（10个字符长度）
- 将获取的数据保存到随机命名的.dart文件中
- 支持自定义保存目录

## 使用方法

1. 确保已安装Dart SDK
2. 运行 `dart pub get` 安装依赖
3. 运行 `dart run network_data_fetcher.dart` 执行程序

## 依赖

- `http` 包：用于HTTP请求

## 文件说明

- `network_data_fetcher.dart`：主程序文件
- `pubspec.yaml`：项目配置文件
- `YHQZpOBe4l.dart`：示例输出文件（随机命名）

## 核心函数

`fetchAndSaveNetworkData(String url, {String directory = '.'})`：
- 异步获取网络数据并保存到随机命名的.dart文件中
- 返回保存的文件路径