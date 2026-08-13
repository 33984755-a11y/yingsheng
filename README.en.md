<p align="center">
  <img src="Assets/Yingsheng-AppIcon-1024.png" alt="Yingsheng Logo" width="180">
</p>

<h1 align="center">应声 · Yingsheng</h1>

<p align="center">
  <strong>Hear every meaningful change from your coding agents.</strong><br>
  A local-first macOS menu-bar companion for visual status and sound notifications.
</p>

<p align="center">
  <a href="README.md">简体中文</a> · English
</p>

<p align="center">
  <img src="https://img.shields.io/badge/macOS-14%2B-111111?style=flat-square&logo=apple" alt="macOS 14+">
  <img src="https://img.shields.io/badge/Swift-5.10-F05138?style=flat-square&logo=swift&logoColor=white" alt="Swift 5.10">
  <a href="https://github.com/33984755-a11y/yingsheng/stargazers"><img src="https://img.shields.io/github/stars/33984755-a11y/yingsheng?style=flat-square" alt="GitHub Stars"></a>
</p>

## Why Yingsheng?

Coding agents should not require constant terminal babysitting. Yingsheng stays in the macOS menu bar, pulses its friendly blob mark while an agent works, plays distinct cues for important states, and lets you jump back to the relevant session when attention is needed.

## Highlights

| Capability | What it does |
|---|---|
| Dynamic menu-bar mark | Pulses every 0.7 seconds while an agent is running |
| Status sounds | Distinct cues for accepted, running, completed, interrupted, and permission states |
| One-click mute | Silences automatic cues and previews while preserving volume and sound choices |
| Session jump-back | Returns to the relevant terminal, editor window, or tab |
| Multi-agent monitoring | Combines CLI hooks with local process discovery |
| Keep awake | Prevents sleep during long-running tasks when enabled |
| Local-first privacy | No prompts, tokens, accounts, or telemetry are collected |
| Ice compatibility | Uses a standard macOS template image for layout and visibility control |

## Quick Start

```bash
git clone https://github.com/33984755-a11y/yingsheng.git
cd yingsheng
python3 -m pip install pillow
./script/build_and_run.sh
```

The packaged application is created at `dist/应声.app`. Open the blob icon in the menu bar, choose **Agent Management**, and enable the coding agents you want to watch.

## Supported agents

Verified hook adapters are included for Claude Code, OpenAI Codex, Gemini CLI, Cursor Agent, Trae, Droid, Qoder, Qwen Code, Kimi, Kimi Code, Mistral Vibe, CodeBuddy, WorkBuddy, and Kiro CLI. Additional agents can still be discovered through local process monitoring.

## How it works

```text
Coding agent hooks ──▶ ~/.yingsheng/bin/yingsheng-bridge
                                      │
Local process discovery ──────────────┤
                                      ▼
                         Yingsheng menu-bar app
                         ├─ updates session state
                         ├─ plays notification cues
                         └─ jumps back to the host app
```

Yingsheng only activates host applications that are already running. The bridge exits immediately and never blocks an agent, even when Yingsheng is closed.

## Build and package

Requires macOS 14 or newer and Swift 5.10.

```bash
# Debug app
./script/build_and_run.sh

# Local unsigned DMG
./script/release.sh --skip-notarization 0.1.0
```

Signed distribution uses Apple Developer ID credentials through `YINGSHENG_*` environment variables.

## Privacy

Yingsheng processes local process metadata, TTY information, working directories, agent types, and hook events. It does not collect prompts, responses, API keys, tokens, account data, usage analytics, or telemetry.

## Contributing

[Report an issue](https://github.com/33984755-a11y/yingsheng/issues) · [Open a pull request](https://github.com/33984755-a11y/yingsheng/pulls)
