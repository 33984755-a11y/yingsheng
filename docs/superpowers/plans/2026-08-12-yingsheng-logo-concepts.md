# 应声 Logo 概念图实施计划

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 生成一张包含三款原创应用图标及其对应菜单栏小图标的评审概念板。

**Architecture:** 使用用户提供图片仅作为气质参考，通过图像生成创建全新轮廓。概念板上排展示 A/B/C 三款彩色 macOS 应用图标，下排展示对应的单色菜单栏符号及 18 px 视觉模拟；本阶段不替换仓库资源。

**Tech Stack:** OpenAI 内置图像生成、PNG 概念板、macOS 菜单栏尺寸模拟

## Global Constraints

- 蓝色渐变圆角底、白色或浅蓝白色软质精灵。
- A 为回声精灵，B 为星光精灵，C 为极简精灵。
- 不复制参考图轮廓、眼睛比例或内部负形。
- 无品牌文字、无鸟元素、无水印。
- 菜单栏符号为单色、清晰、适合 16–22 px。
- 首轮仅用于评审，不替换应用资源。

---

### Task 1: 生成应用图标与菜单栏符号概念板

**Files:**
- Create: preview image returned inline by the built-in image generator

**Interfaces:**
- Consumes: `docs/superpowers/specs/2026-08-12-yingsheng-logo-redraw-design.md` 和用户参考图片。
- Produces: 一张 A/B/C 三列概念板，每列含彩色应用图标、单色菜单栏符号和小尺寸预览。

- [ ] **Step 1: 生成三列概念板**

使用 `image_gen`，明确三款造型差异、统一背景和网格，禁止复刻参考图。

- [ ] **Step 2: 视觉验收**

检查三款是否轮廓不同、应用图标无文字、菜单栏符号在小尺寸下可辨认，且没有鸟形或参考图原轮廓。

- [ ] **Step 3: 展示并收集选择**

在对话中展示概念板，请用户选择 A、B、C 或指出需要组合的元素。选定后再制作最终 1024×1024 应用图标和矢量风格菜单栏符号。

