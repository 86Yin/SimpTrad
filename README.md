# 简体和繁体互转模组

## 函数

### `string ST_ToTraditional( str )`

将简体转换为繁体

- **参数**：`str` — 待转换的字符串
- **返回值**：转换后的字符串

### `string ST_ToSimplified( str )`

将繁体转换为简体

- **参数**：`str` — 待转换的字符串
- **返回值**：转换后的字符串

## 示例

```squirrel
string trad = ST_ToTraditional( "绘之音" )
print( trad ) // 输出：繪之音

string simp = ST_ToSimplified( "繪之音" )
print( simp ) // 输出：绘之音