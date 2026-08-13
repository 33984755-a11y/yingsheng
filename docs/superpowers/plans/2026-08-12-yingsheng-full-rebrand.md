# Yingsheng Full Rebrand Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace the visible and internal Bugu branding with 应声/Yingsheng, install the approved soft-blob app and animated menu-bar identity, and make the repository ready for the user's own GitHub origin without retaining upstream update, audio, or marketing assets.

**Architecture:** Keep the existing SwiftUI monitoring behavior, but rename the SwiftPM product/target and source types, isolate the custom logo in a reusable SwiftUI shape, and migrate hook storage from `.bugu` to `.yingsheng` while removing legacy hooks safely. Replace the upstream audio pack with newly generated Yingsheng cues and disable upstream release checks until the user's repository URL is configured.

**Tech Stack:** Swift 5.10, SwiftUI, Swift Package Manager, shell packaging scripts, Python/Pillow icon generation, AVFoundation audio playback.

## Global Constraints

- Visible Chinese product name is `应声`; internal Latin identifier is `Yingsheng`.
- Bundle identifier is `com.gewei.yingsheng`.
- The app icon uses the approved blue rounded square and friendly white soft-blob face.
- Idle menu icon is the blob outline; running alternates outline/filled at the existing pulse interval.
- Completion, interruption, and permission states retain the existing semantic symbols.
- No upstream release URL or original Bugu audio is shipped.
- Acknowledgement of upstream authorship must not be falsely removed; publication remains contingent on permission or a valid license.

---

### Task 1: Add a brand residue test

**Files:**
- Create: `script/check_brand_residue.sh`
- Modify: `script/check_chinese_ui.sh`

**Interfaces:**
- Consumes: repository text files excluding `.git`, `.build`, and historical planning documents.
- Produces: a failing nonzero audit while disallowed upstream runtime/marketing identifiers remain.

- [ ] **Step 1: Write the audit script with explicit forbidden runtime tokens**
- [ ] **Step 2: Run `bash script/check_brand_residue.sh` and verify it fails**
- [ ] **Step 3: Update the Chinese UI audit paths for the renamed target**
- [ ] **Step 4: Commit the failing audit**

### Task 2: Rename the Swift package and application identity

**Files:**
- Modify: `Package.swift`
- Move: `Sources/Bugu` to `Sources/Yingsheng`
- Move: `Tests/BuguTests` to `Tests/YingshengTests`
- Modify: renamed Swift sources and tests

**Interfaces:**
- Produces: executable module `Yingsheng`, app entry point `YingshengApp`, and sound types `YingshengSoundProfile`/`YingshengSoundEngine`.

- [ ] **Step 1: Rename directories, package product, target, test target, imports, and app/sound types**
- [ ] **Step 2: Run `swift build` and verify compilation**
- [ ] **Step 3: Run the available unit-test command**
- [ ] **Step 4: Commit the identity rename**

### Task 3: Install the approved app icon and custom menu-bar mark

**Files:**
- Create: `Sources/Yingsheng/YingshengLogo.swift`
- Create: `Assets/Yingsheng-logo-source.png`
- Create: `Assets/Yingsheng-AppIcon-1024.png`
- Modify: `Sources/Yingsheng/YingshengApp.swift`
- Modify: `script/generate_app_icon.py`
- Modify: `script/build_and_run.sh`
- Modify: `script/release.sh`

**Interfaces:**
- Produces: `YingshengLogoShape`, reusable outline/filled logo views, generated `.icns`, and custom `MenuBarExtra` label rendering.

- [ ] **Step 1: Add shape snapshot/geometry assertions where practical**
- [ ] **Step 2: Extract a clean square icon source from the approved redraw and regenerate icon sizes**
- [ ] **Step 3: Implement the friendly blob as a SwiftUI shape with outline and filled modes**
- [ ] **Step 4: Replace `bird`/`bird.fill` only for idle and running app/menu states**
- [ ] **Step 5: Build and launch the app to visually verify the app icon and pulse**
- [ ] **Step 6: Commit the icon replacement**

### Task 4: Rename hook storage with backward-safe cleanup

**Files:**
- Modify: `Sources/Yingsheng/HookIntegration.swift`
- Modify: `Sources/Yingsheng/HookEventWatcher.swift`
- Modify: `Sources/Yingsheng/AgentSessionLauncher.swift`
- Modify: `Tests/YingshengTests/HookActionMappingTests.swift`

**Interfaces:**
- Produces: `~/.yingsheng`, `yingsheng-bridge`, `yingsheng:<project>`, and cleanup recognition for legacy Bugu hook entries without writing them again.

- [ ] **Step 1: Add failing tests for new paths/tags and legacy cleanup recognition**
- [ ] **Step 2: Rename owned paths, generated bridge text, terminal tags, backups, and Kiro agent data**
- [ ] **Step 3: Preserve legacy removal matching so existing installations do not leave duplicate hooks**
- [ ] **Step 4: Run focused tests and build**
- [ ] **Step 5: Commit hook migration**

### Task 5: Replace the bundled audio identity

**Files:**
- Delete: `Assets/Sounds-Source/bugu-pack-v2-raw/*`
- Delete: `Resources/Sounds/bugu-pack/*`
- Create: `Assets/Sounds-Source/yingsheng-pack/*`
- Create: `Resources/Sounds/yingsheng-pack/*`
- Modify: `Sources/Yingsheng/YingshengSoundEngine.swift`
- Modify: `Package.swift`
- Modify: packaging scripts

**Interfaces:**
- Produces: five short original Yingsheng notification cues mapped to start, running, permission, done, and interrupted states.

- [ ] **Step 1: Generate five restrained original tones with distinct semantic contours**
- [ ] **Step 2: Replace resource paths and profile identifiers with `yingsheng`**
- [ ] **Step 3: Verify every audio resource is loadable and contains no copied upstream bytes**
- [ ] **Step 4: Build and preview each cue**
- [ ] **Step 5: Commit the new sound pack**

### Task 6: Remove upstream publishing and marketing configuration

**Files:**
- Modify: `Sources/Yingsheng/UpdateChecker.swift`
- Modify: `Tests/YingshengTests/UpdateCheckerTests.swift`
- Modify: `script/build_and_run.sh`
- Modify: `script/release.sh`
- Modify: `Resources/ExportOptions.plist`
- Rewrite: `README.md`
- Rewrite: `README.en.md`
- Delete/replace: old logo assets

**Interfaces:**
- Produces: local build `应声.app`, bundle ID `com.gewei.yingsheng`, `YINGSHENG_*` release variables, neutral repository placeholders, and documentation owned by the new project.

- [ ] **Step 1: Make update URLs configurable and disabled when no user GitHub repository is set**
- [ ] **Step 2: Rename build/release variables, app filenames, metadata, and copyright holder**
- [ ] **Step 3: Rewrite both READMEs for 应声 without upstream badges or promotional links**
- [ ] **Step 4: Preserve a factual attribution notice separately rather than claiming original authorship**
- [ ] **Step 5: Build the packaged app and commit publishing cleanup**

### Task 7: Verify full migration

**Files:**
- Modify: `script/check_brand_residue.sh` only if verified exclusions are required.

**Interfaces:**
- Consumes: complete repository and packaged app.
- Produces: evidence that no old brand is active in source, assets, runtime configuration, package metadata, or user-visible documentation.

- [ ] **Step 1: Run `bash script/check_brand_residue.sh` and require PASS**
- [ ] **Step 2: Run `bash script/check_chinese_ui.sh` and require PASS**
- [ ] **Step 3: Run `swift build` and available tests**
- [ ] **Step 4: Build and launch `应声.app`; inspect icon, menu pulse, Chinese UI, and all five sounds**
- [ ] **Step 5: Run a final asset hash/name scan and review `git diff --check`**
- [ ] **Step 6: Commit verification results and report any unavoidable attribution/legal caveat**
