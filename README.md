# Tibetan Calendar Data - HarmonyOS 版本

藏历数据提供库，适用于鸿蒙应用开发。本库提供了从 1952 年到 2050 年的完整藏历数据查询功能。

## 功能特性

- ✅ 查询单日藏历数据（通过公历日期）
- ✅ 查询整月藏历数据
- ✅ 查询整年藏历数据
- ✅ 支持日期范围：1952-2050
- ✅ 线程安全的数据缓存机制
- ✅ 异步数据加载

## 安装

### 方式一：本地 HAR 包引用

1. 将本库编译为 HAR 包
2. 在您的鸿蒙项目 `oh-package.json5` 中添加依赖：

```json
{
  "dependencies": {
    "tibetan-calendar-data": "file:../tibetan-calendar-data-hos"
  }
}
```

### 方式二：源码引用

直接将本库源码复制到您的项目中，并确保资源文件位于 `src/main/resources/rawfile/` 目录下。

## 使用方法

### 导入库

```typescript
import { TibetanCalendarDataProvider, DayData } from 'tibetan-calendar-data';
```

### 获取单例实例

```typescript
const calendarProvider = TibetanCalendarDataProvider.getInstance();
```

### 查询单日数据

```typescript
const dayData = await calendarProvider.getDayData(2024, 1, 1);
if (dayData) {
  console.log(`藏历年: ${dayData.tibetan_year}`);
  console.log(`藏历月: ${dayData.tibetan_month}`);
  console.log(`藏历日: ${dayData.tibetan_day}`);
  console.log(`节日: ${dayData.festival}`);
}
```

### 通过 Date 对象查询

```typescript
const date = new Date(2024, 0, 1);
const dayData = await calendarProvider.getDayDataByDate(date);
```

### 查询整月数据

```typescript
const monthData = await calendarProvider.getMonthData(2024, 1);
monthData.forEach(day => {
  console.log(`${day.gregorian_month}/${day.gregorian_day}: ${day.tibetan_day}`);
});
```

### 查询整年数据

```typescript
const yearData = await calendarProvider.getYearData(2024);
console.log(`2024年共有 ${yearData.length} 天的数据`);
```

### 获取可用年份范围

```typescript
const years = calendarProvider.availableYears;
console.log(`可用年份: ${years[0]} 到 ${years[years.length - 1]}`);
```

### 预加载数据

```typescript
await calendarProvider.preloadYear(2024);
await calendarProvider.preloadAllYears();
```

### 清除缓存

```typescript
calendarProvider.clearCache();
```

## 数据结构

### DayData

每日藏历数据包含以下字段：

```typescript
interface DayData {
  gregorian_year: number;        // 公历年
  gregorian_month: number;       // 公历月
  gregorian_day: number;         // 公历日
  weekday: number;               // 星期几 (0-6)
  tibetan_year: string;          // 藏历年（如"水兔"）
  tibetan_year_element: string;  // 藏历年元素（如"水"）
  tibetan_year_animal: string;   // 藏历年生肖（如"兔"）
  tibetan_month: string;         // 藏历月（如"十一"）
  tibetan_month_name: string;    // 藏历月份名称（如"庄严月"）
  tibetan_day: string;           // 藏历日（如"十八"）
  is_leap_day: boolean;          // 是否闰日
  is_month_start: boolean;       // 是否月初
  is_year_start: boolean;        // 是否年初
  festival: string;              // 节日名称
  special_note: string;          // 特殊备注
  solar_eclipse: boolean;        // 是否日食
  lunar_eclipse: boolean;        // 是否月食
  eclipse_detail: string;        // 日食月食详情
}
```

## 项目结构

```
tibetan-calendar-data-hos/
├── index.ets                           # 主导出文件
├── oh-package.json5                    # 包配置
├── hvigorfile.ts                       # 构建配置
├── build-profile.json5                 # 构建配置文件
└── src/
    └── main/
        ├── module.json5                # 模块配置
        ├── ets/
        │   ├── TibetanCalendarDataProvider.ets  # 主要提供者类
        │   └── types/
        │       └── index.ets           # 类型定义
        └── resources/
            └── rawfile/                # JSON 数据文件
                ├── 1952.json
                ├── 1953.json
                └── ... (到 2050.json)
```

## 注意事项

1. 所有查询方法都是异步的，需要使用 `await` 或 `.then()` 调用
2. 数据加载采用懒加载机制，首次查询某年数据时会从资源文件加载
3. 已加载的数据会被缓存，后续查询会更快
4. 线程安全：缓存机制已实现线程安全保护

## 许可证

MIT License

## 原始项目

本项目基于 Swift 版本的 [TibetanCalendarData](https://github.com/yourusername/tibetan-calendar-data) 转换而来，专为鸿蒙应用开发优化。