# 应声简体中文汉化实施计划

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 将 Bugu 的全部用户可见界面和动态反馈汉化为简体中文，并把用户可见产品名改为“应声”。

**Architecture:** 保持现有 SwiftUI、模型和 Hook 架构不变，直接替换用户可见字符串。协议字段、CLI 名称、系统音效名、Bundle ID、配置目录和 Hook 标识保持不变，避免引入兼容性或迁移风险。

**Tech Stack:** Swift 5.10、SwiftUI、AppKit、XCTest、Swift Package Manager

## Global Constraints

- 最低系统版本保持 macOS 14。
- 用户可见产品名统一为“应声”。
- 专有名词 Agent、CLI、Codex、Warp、Ghostty 保留英文。
- 不修改 Logo、菜单栏图标、音频文件、Bundle ID、配置目录或 Hook 路径。
- 不引入语言切换器或新的本地化框架。

---

### Task 1: 主菜单与动态状态汉化

**Files:**
- Modify: `Sources/Bugu/BuguApp.swift`
- Modify: `Sources/Bugu/BuguSoundEngine.swift`
- Test: `Tests/BuguTests/HookActionMappingTests.swift`（现有回归测试，无需改动）

**Interfaces:**
- Consumes: 现有 `BeaconModel.statusTitle`、`statusSubtitle`、`lastEventMessage`、`BuguSoundProfile.displayName`。
- Produces: 保持这些属性和枚举签名不变，仅返回中文用户文案。

- [ ] **Step 1: 记录汉化前的英文字符串扫描结果**

Run:

```bash
rg -n 'Text\("[A-Za-z]|Button\("[A-Za-z]|Toggle\("[A-Za-z]|return "(Idle|Coding|Task|System|Bugu Pack|Custom)' Sources/Bugu/BuguApp.swift Sources/Bugu/BuguSoundEngine.swift
```

Expected: 命中主菜单、状态标题、音效包和操作按钮的英文字符串，作为汉化前基线。

- [ ] **Step 2: 汉化应用标题、主菜单和最近会话区域**

在 `Sources/Bugu/BuguApp.swift` 中进行以下明确替换：

```swift
MenuBarExtra("应声", systemImage: model.menuIconName)
Window("应声 · Agent 管理", id: "main")
Text("应声 · \(model.statusTitle)")

Toggle("保持 Mac 唤醒", isOn: $model.keepAwakeEnabled)
Toggle("监控编码 Agent", isOn: $model.autoWatchEnabled)
Text("心跳提醒")
Text("提示音量")
Text("音效包")
Text("状态音效")

Button("开始")
Button("运行中")
Button("完成")
Button("已中断")
Button("需要授权")

Text("最近会话")
Text("每个任务显示独立状态 · 点击即可跳转")
Text("暂无活跃会话")
DisclosureGroup("更早的会话（\(model.olderSessions.count)）")

Button("管理 Agent…")
Button("检查更新")
Button("退出应声")
```

将心跳选项改为 `10 秒`、`30 秒`、`1 分钟`、`5 分钟`、`10 分钟`、`30 分钟`，但保留原有整数 tag。

- [ ] **Step 3: 汉化状态模型与事件反馈**

保持 `TaskState` 和方法签名不变，把返回值改为：

```swift
// statusTitle
"空闲"
"正在编码"
"任务已完成"
"任务已中断"
"等待授权"

// statusSubtitle
"已启用保持唤醒"
"当前没有监控任务"
"开始于 \(Self.relativeFormatter.localizedString(for: startedAt, relativeTo: Date()))"
"完成于 \(Self.relativeFormatter.localizedString(for: finishedAt, relativeTo: Date()))"
"中断于 \(Self.relativeFormatter.localizedString(for: finishedAt, relativeTo: Date()))"
"自 \(Self.relativeFormatter.localizedString(for: at, relativeTo: Date())) 起等待"
```

把更新检查和 Hook 事件反馈分别改为“检查更新失败，请检查网络连接。”“发现新版本：v…。”“应声已是最新版本（v…）。”“会话已开始”“本轮已完成”“本轮执行失败”“需要你的操作”。

- [ ] **Step 4: 汉化音效包名称和调试区**

在 `Sources/Bugu/BuguSoundEngine.swift` 中返回：

```swift
case .system: return "系统音效"
case .bugu: return "应声音效"
case .custom: return "自定义"
```

系统音效内部名称 `Funk`、`Hero`、`Blow`、`Basso`、`Ping` 保持不变。在 `BuguApp.swift` 中把调试区改为“调试”“模拟 Agent”“模拟中断”“重置监控”，说明改为“启动一个短暂的模拟 Codex 进程，用于测试自动检测。”

- [ ] **Step 5: 构建并运行单元测试**

Run:

```bash
./script/test.sh
```

Expected: XCTest 全部通过，退出码为 0。

- [ ] **Step 6: 提交主菜单汉化**

```bash
git add Sources/Bugu/BuguApp.swift Sources/Bugu/BuguSoundEngine.swift
git commit -m "feat: localize main UI as Yingsheng"
```

---

### Task 2: Agent 管理与会话回退文案汉化

**Files:**
- Modify: `Sources/Bugu/BuguApp.swift`
- Modify: `Sources/Bugu/RecentSessionStore.swift`
- Test: `Tests/BuguTests/RecentSessionStoreTests.swift`

**Interfaces:**
- Consumes: `RecentSessionStore.load(liveAgents:)` 和现有 `RecentSession` 模型。
- Produces: 新增内部纯函数 `RecentSessionStore.liveSessionTitle(agentName: String, hasWorkingDirectory: Bool) -> String`；数据结构、ID 和 Agent 名称不变。

- [ ] **Step 1: 添加会话缺省标题断言**

在 `Tests/BuguTests/RecentSessionStoreTests.swift` 新增：

```swift
func testLiveSessionTitleUsesChineseFallback() {
    XCTAssertEqual(
        RecentSessionStore.liveSessionTitle(agentName: "Codex", hasWorkingDirectory: false),
        "运行中 · Codex"
    )
    XCTAssertEqual(
        RecentSessionStore.liveSessionTitle(agentName: "Codex", hasWorkingDirectory: true),
        "运行中"
    )
}
```

- [ ] **Step 2: 运行目标测试确认英文缺省值不满足新断言**

Run:

```bash
swift test --filter RecentSessionStoreTests
```

Expected: 编译失败并提示 `RecentSessionStore` 没有成员 `liveSessionTitle`。

- [ ] **Step 3: 汉化会话缺省标题**

在 `Sources/Bugu/RecentSessionStore.swift` 中进行以下替换，Agent 产品名保持不变：

```swift
static func liveSessionTitle(agentName: String, hasWorkingDirectory: Bool) -> String {
    hasWorkingDirectory ? "运行中" : "运行中 · \(agentName)"
}

title: liveSessionTitle(agentName: agent.name, hasWorkingDirectory: cwd != nil)
title: parsed.title ?? "Claude 会话"
let title = (object["thread_name"] as? String).map { clip($0) } ?? "Codex 会话"
```

- [ ] **Step 4: 汉化 Agent 管理窗口**

在 `Sources/Bugu/BuguApp.swift` 中使用以下文案：

```swift
Text("Agent 管理")
Text("选择要接入应声的编码 Agent，以便即时、准确地获取开始、完成和授权事件。启用 Agent 会修改对应的 CLI 配置；修改前会自动备份，并可随时恢复。")
Text("已启用 \(enabledCount) 个 · 已检测 \(detectedCount) 个 · 共支持 \(HookIntegration.supportedCLIs.count) 个")
Text("启用辅助功能以精确跳转标签页")
Text("精确跳转到 Warp 或 Ghostty 标签页需要使用系统事件；未授权时，应声只会激活对应应用。")
Button("授权…")
Button("启用所有已检测 Agent")
Button("全部停用")
Text(cli.isAvailable ? "此 Mac 已检测到" : "尚未安装")
```

会话按钮帮助文本改为“跳转到 \(session.projectName) 中的 \(session.agent)”和“历史会话”。

- [ ] **Step 5: 运行目标测试和完整测试**

Run:

```bash
swift test --filter RecentSessionStoreTests
./script/test.sh
```

Expected: 两条命令均退出码 0，所有测试通过。

- [ ] **Step 6: 提交管理界面与会话文案汉化**

```bash
git add Sources/Bugu/BuguApp.swift Sources/Bugu/RecentSessionStore.swift Tests/BuguTests/RecentSessionStoreTests.swift
git commit -m "feat: localize agent management and sessions"
```

---

### Task 3: 残留英文审计与真实应用验收

**Files:**
- Modify: `Sources/Bugu/BuguApp.swift`
- Modify: `Sources/Bugu/BuguSoundEngine.swift`
- Modify: `Sources/Bugu/RecentSessionStore.swift`
- Verify: `script/build_and_run.sh`

**Interfaces:**
- Consumes: Task 1 和 Task 2 的汉化结果。
- Produces: 可运行的简体中文“应声”菜单栏应用；不改变内部协议和持久化接口。

- [ ] **Step 1: 扫描剩余用户可见英文**

Run:

```bash
rg -n 'Text\("[A-Za-z]|Button\("[A-Za-z]|Toggle\("[A-Za-z]|DisclosureGroup\("[A-Za-z]|\.help\([^\n]*"[A-Za-z]|lastEventMessage = "[A-Za-z]|return "(Idle|Coding|Task|System|Bugu Pack|Custom)' Sources/Bugu
```

Expected: 不命中用户界面英文。允许命中 CLI/Agent 产品名、协议字段、系统音效名、URL、路径和内部 Hook 标识。

- [ ] **Step 2: 检查可见旧品牌名**

Run:

```bash
rg -n '"[^"\n]*(Bugu|布谷)[^"\n]*"' Sources/Bugu/BuguApp.swift Sources/Bugu/BuguSoundEngine.swift Sources/Bugu/RecentSessionStore.swift
```

Expected: 不命中用户可见旧品牌文案；资源子目录、类型名和内部标识不在本次扫描范围内。

- [ ] **Step 3: 构建并启动应用**

Run:

```bash
PATH="../work/bugu-build-venv/bin:$PATH" ./script/build_and_run.sh
```

Expected: 输出 `Build complete!`，生成并启动 `dist/Bugu.app`。

- [ ] **Step 4: 手动验收真实界面**

打开菜单栏应用，确认：顶部显示“应声 · 空闲”；主菜单、状态音效、最近会话、调试区和 Agent 管理窗口均为中文；专有名词和 Agent 名称未被错误翻译；控件未因中文文案截断。

- [ ] **Step 5: 提交最终审计结果**

```bash
git add Sources/Bugu/BuguApp.swift Sources/Bugu/BuguSoundEngine.swift Sources/Bugu/RecentSessionStore.swift
git diff --cached --quiet || git commit -m "fix: remove remaining English UI copy"
```
