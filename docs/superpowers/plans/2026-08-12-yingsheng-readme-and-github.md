# Yingsheng Product README and GitHub Publishing Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Deliver a polished bilingual product README for 应声 and publish the verified project to the user's public GitHub repository at `33984755-a11y/yingsheng`.

**Architecture:** `README.md` is the Chinese product landing page and links to the concise English `README.en.md`; both consume the tracked icon under `Assets/`. Publishing keeps the predecessor remote untouched, adds a dedicated `yingsheng` remote, and maps the completed feature branch to the new repository's `main` branch.

**Tech Stack:** GitHub-flavored Markdown, Git, GitHub CLI, Swift Package Manager validation.

## Global Constraints

- The only product brand is `应声 · Yingsheng`.
- Repository links use `https://github.com/33984755-a11y/yingsheng`.
- Do not invent releases, download counts, user counts, test counts, or performance claims.
- State that the project is an authorized secondary development based on public predecessor code.
- Keep the predecessor `origin` remote unchanged and publish through a new `yingsheng` remote.

---

### Task 1: Product README

**Files:**
- Modify: `README.md`
- Modify: `README.en.md`
- Modify: `NOTICE.md`

**Interfaces:**
- Consumes: `Assets/Yingsheng-AppIcon-1024.png`, supported CLI data in `Sources/Yingsheng/HookIntegration.swift`, build scripts, and the approved README design spec.
- Produces: a Chinese GitHub landing page, English companion, and accurate authorization notice.

- [ ] **Step 1: Add a documentation audit that checks the product heading, icon path, repository URL, Quick Start, features, supported agents, privacy, and authorization statement**

Run:
```bash
for token in '应声 · Yingsheng' 'Assets/Yingsheng-AppIcon-1024.png' '33984755-a11y/yingsheng' '快速开始' '支持的 Agent' '隐私' '已获得原作者授权'; do rg -F "$token" README.md; done
```
Expected before rewrite: FAIL on at least `支持的 Agent` and `已获得原作者授权`.

- [ ] **Step 2: Rewrite `README.md` as the approved product landing page**

The document must contain: centered logo and title, English link, truthful badges, one-sentence product promise, feature matrix, three-step quick start, supported-agent table, status/sound table, architecture flow, build/release commands, privacy, authorization, and contribution links.

- [ ] **Step 3: Align `README.en.md` and `NOTICE.md`**

Use the same repository URL and explicitly record that the user states authorization was obtained from the predecessor's rights holder.

- [ ] **Step 4: Run documentation and repository validation**

Run:
```bash
bash script/check_brand_residue.sh
bash script/check_chinese_ui.sh
swift build
git diff --check
test -f Assets/Yingsheng-AppIcon-1024.png
```
Expected: every command exits 0.

- [ ] **Step 5: Commit the documentation**

```bash
git add README.md README.en.md NOTICE.md
git commit -m "docs: publish Yingsheng product README"
```

### Task 2: GitHub Repository Publishing

**Files:**
- No source files modified.
- Remote state: create `33984755-a11y/yingsheng`; add local remote `yingsheng`.

**Interfaces:**
- Consumes: clean, committed `feature/yingsheng-localization` HEAD.
- Produces: public GitHub repository whose default branch is `main` and whose homepage renders the new README.

- [ ] **Step 1: Verify GitHub identity and repository absence**

```bash
test "$(gh api user --jq .login)" = "33984755-a11y"
! gh repo view 33984755-a11y/yingsheng >/dev/null 2>&1
```
Expected: both commands exit 0.

- [ ] **Step 2: Create the public repository**

```bash
gh repo create 33984755-a11y/yingsheng --public --description "应声：macOS 菜单栏编码 Agent 状态与声音提醒工具"
```
Expected: GitHub returns the new repository URL.

- [ ] **Step 3: Add the dedicated remote and push the completed branch as `main`**

```bash
git remote add yingsheng https://github.com/33984755-a11y/yingsheng.git
git push -u yingsheng HEAD:main
```
Expected: remote branch `main` is created without changing `origin`.

- [ ] **Step 4: Verify the published repository**

```bash
gh repo view 33984755-a11y/yingsheng --json url,visibility,defaultBranchRef
gh api repos/33984755-a11y/yingsheng/readme --jq '.path'
test "$(git rev-parse HEAD)" = "$(git ls-remote yingsheng refs/heads/main | cut -f1)"
```
Expected: public visibility, default branch `main`, README path `README.md`, and matching local/remote commit hashes.
