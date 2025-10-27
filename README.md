# 偶数过滤器

这个JavaScript函数可以过滤数组中的偶数，并将结果保存到一个随机命名的文件中。

## 功能

- 过滤输入数组中的所有偶数
- 将原始数组、过滤后的偶数数组和偶数个数保存到JSON文件中
- 使用随机文件名（基于时间戳和随机数）避免文件名冲突

## 文件说明

- `filterEvenNumbers.js` - 主函数文件
- 随机命名的JSON文件（例如 `even_numbers_1761579866939_4285.json`）- 保存过滤结果

## 使用方法

```javascript
const { filterAndSaveEvenNumbers } = require('./filterEvenNumbers');

// 示例使用
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const filePath = filterAndSaveEvenNumbers(numbers);
// 输出: 包含偶数的随机命名JSON文件路径
```

## JSON文件内容格式

```json
{
  "originalArray": [1, 2, 3, 4, 5, 6, 7, 8, 9, 10],
  "evenNumbers": [2, 4, 6, 8, 10],
  "count": 5
}
```