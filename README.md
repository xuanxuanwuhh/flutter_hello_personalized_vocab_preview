# flutter_hello_personalized_vocab_preview

基于 Flutter Hello World 课堂任务改造的单词记忆卡片项目，用于展示 Flutter 组件化界面、状态切换、交互反馈和跨平台运行能力。

## 项目简介

该项目将默认计数器示例改造成单词打卡 / 单词记忆卡片工具，围绕课堂学习关键词构建了可翻面、可筛选、可标记掌握状态的学习界面，适合用于课程实验展示与 Flutter 入门练习。

## 主要功能

- 个性化首页标题与应用主题
- 单词卡片正反翻面查看
- 按类别筛选学习内容
- 标记已掌握单词
- 学习进度统计展示
- 响应式布局，适配较宽和较窄屏幕

## 技术栈

- Flutter
- Dart
- Material 3

## 运行方式

在项目根目录执行：

```bash
flutter pub get
flutter run -d chrome
```

如需在其他平台运行，可使用：

```bash
flutter run -d windows
flutter run -d android
```

## 项目结构

```text
lib/main.dart        应用入口与主要页面逻辑
pubspec.yaml         依赖与项目配置
```

## 说明

当前版本聚焦课堂实验演示，核心逻辑集中在 `lib/main.dart`，便于初学阶段理解 Flutter 页面结构、状态管理和交互实现。