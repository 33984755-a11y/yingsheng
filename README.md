<p align="center">
  <img src="Assets/Yingsheng-AppIcon-1024.png" alt="应声 Logo" width="180">
</p>

<h1 align="center">应声 · Yingsheng</h1>

<p align="center">
  <strong>让编码 Agent 的每一次状态变化，都有回应。</strong><br>
  驻留在 macOS 菜单栏，通过动态图标和声音提醒，让你不盯终端也能掌握任务进度。
</p>

<p align="center">
  简体中文 · <a href="README.en.md">English</a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/macOS-14%2B-111111?style=flat-square&logo=apple" alt="macOS 14+">
  <img src="https://img.shields.io/badge/Swift-5.10-F05138?style=flat-square&logo=swift&logoColor=white" alt="Swift 5.10">
  <img src="https://img.shields.io/badge/界面-简体中文-1677FF?style=flat-square" alt="简体中文界面">
  <a href="https://github.com/33984755-a11y/yingsheng/stargazers"><img src="https://img.shields.io/github/stars/33984755-a11y/yingsheng?style=flat-square" alt="GitHub Stars"></a>
</p>

---

## 为什么需要应声？

编码 Agent 开始工作后，你通常只有两种选择：守在终端前反复确认，或者离开屏幕后错过完成、失败和授权请求。

**应声提供第三种选择：让任务主动回应你。**

它常驻菜单栏，在 Agent 运行时让软团子图标轻轻闪烁，并为开始、运行、完成、中断和等待授权播放不同提示音。你可以继续写文档、开会或休息，需要处理时再一键回到对应会话。

## 核心功能

| 能力 | 说明 |
|---|---|
| 🫧 **动态图标** | 空闲时显示团子轮廓，Agent 运行时以 0.7 秒节奏闪烁 |
| 🔔 **状态音效** | 为开始、运行、完成、中断和授权请求提供不同声音反馈 |
| 🧭 **会话跳转** | 点击最近会话，返回对应的终端、编辑器窗口或标签页 |
| 🤖 **多 Agent 监控** | 通过 Hook 与本机进程检测追踪多个编码 Agent |
| 🌙 **保持唤醒** | 长任务运行时阻止 Mac 自动休眠，可随时关闭 |
| 🎛️ **灵活音效** | 支持系统音效、原创应声音效包和自定义系统声音 |
| 🔇 **一键静音** | 关闭“声音提醒”即可停止所有自动提示和试听，原音量与音效设置会被保留 |
| 🔒 **本地优先** | 不读取提示词、Token 或账户内容，不包含遥测 |
| 🧊 **兼容 Ice** | 使用标准 macOS 模板图标，可在 Ice 中隐藏、显示和排序 |

## 快速开始

### 1. 获取并构建

```bash
git clone https://github.com/33984755-a11y/yingsheng.git
cd yingsheng
./script/build_and_run.sh
```

首次构建需要：

- macOS 14 或更高版本
- Swift 5.10 / Xcode Command Line Tools
- Python 3 与 Pillow（用于生成应用图标）

```bash
python3 -m pip install pillow
```

### 2. 打开应声

构建脚本会生成并启动：

```text
dist/应声.app
```

如果 macOS 阻止首次打开，可在 Finder 中右键 **应声.app → 打开**。

### 3. 接入编码 Agent

1. 点击菜单栏中的软团子图标。
2. 打开 **Agent 管理**。
3. 启用需要监控的 Agent。

应声会在修改 CLI 配置前创建备份，关闭对应开关即可移除所安装的 Hook。

## 支持的 Agent

| Agent / CLI | Hook 接入 | 会话检测 | 精确状态提醒 |
|---|:---:|:---:|:---:|
| Claude Code | ✅ | ✅ | ✅ |
| OpenAI Codex | ✅ | ✅ | ✅ |
| Gemini CLI | ✅ | ✅ | ✅ |
| Cursor Agent | ✅ | ✅ | ✅ |
| Trae | ✅ | ✅ | ✅ |
| Droid / Factory | ✅ | ✅ | ✅ |
| Qoder | ✅ | ✅ | ✅ |
| Qwen Code | ✅ | ✅ | ✅ |
| Kimi / Kimi Code | ✅ | ✅ | ✅ |
| Mistral Vibe | ✅ | ✅ | ✅ |
| CodeBuddy / WorkBuddy | ✅ | ✅ | ✅ |
| OpenCode、Hermes、Pi Agent 等 | — | ✅ | 进程状态 |

> 各 CLI 的 Hook 格式可能随版本变化。如果某个 Agent 升级后无法触发提醒，欢迎提交 Issue 并附上版本号。

## 状态与声音

| 状态 | 菜单栏表现 | 默认含义 |
|---|---|---|
| 空闲 | 团子轮廓 | 当前没有需要处理的任务 |
| 正在运行 | 团子轮廓与实心交替 | Agent 正在执行任务 |
| 已完成 | 绿色完成标记 | 本轮任务已经完成 |
| 已中断 | 红色警告标记 | 任务失败、停止或异常退出 |
| 等待授权 | 橙色手掌标记 | Agent 需要你的确认或输入 |

原创 **应声音效包** 包含 5 个短提示音，也可以切换到 macOS 系统音效或为每种状态选择自定义声音。

## 工作原理

```text
编码 Agent
   │
   ├─ Hook 事件 ──▶ ~/.yingsheng/bin/yingsheng-bridge
   │                         │
   │                         ▼
   └─ 本机进程检测 ──▶ ~/.yingsheng/events.jsonl
                             │
                             ▼
                      应声菜单栏应用
                       ├─ 更新任务状态
                       ├─ 播放提示音
                       └─ 跳转到对应会话
```

应声只激活已经运行的终端或编辑器，不会为了跳转而创建一个空白窗口。Hook bridge 始终快速退出，即使应声没有运行，也不会阻塞编码 Agent。

## 构建与发布

### 本地调试构建

```bash
./script/build_and_run.sh
```

### 构建本地测试 DMG

```bash
./script/release.sh --skip-notarization 0.1.0
```

### 签名与公证

正式分发需要 Apple Developer ID，发布环境变量统一使用 `YINGSHENG_` 前缀：

```bash
export YINGSHENG_DEVELOPER_ID="Developer ID Application: Your Name (TEAMID)"
export YINGSHENG_NOTARY_KEYCHAIN_PROFILE="yingsheng-notary"
./script/release.sh 0.1.0
```

## 项目结构

```text
Sources/Yingsheng/       SwiftUI 应用与监控逻辑
Resources/Sounds/        应声音效包
Assets/                  Logo、应用图标与音效源文件
Tests/YingshengTests/    单元测试
script/                  构建、发布与品牌检查脚本
```

## 隐私

应声在本机读取进程信息、TTY、工作目录、Agent 类型与 Hook 状态，用于区分会话和跳转窗口。

它不会收集或上传：

- 提示词和回复内容
- API Key、Token 或密码
- 账户与服务器信息
- 使用统计或遥测数据

## 参与项目

- [提交问题](https://github.com/33984755-a11y/yingsheng/issues)
- [提出改进](https://github.com/33984755-a11y/yingsheng/pulls)
- 如果应声对你有帮助，欢迎点一个 ⭐

---

<p align="center">
  <strong>应声 · 让 Agent 的每一次变化，都有回应。</strong>
</p>
