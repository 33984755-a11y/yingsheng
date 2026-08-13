# Yingsheng Sound Toggle Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add a persistent `声音提醒` master switch that silences every automatic and manual sound without changing the user's volume or sound profile.

**Architecture:** `BeaconModel` owns and persists the enabled state. Every cue continues through the single `playCue(_:)` boundary, which returns before invoking `YingshengSoundEngine` while muted; the SwiftUI menu binds directly to the model property.

**Tech Stack:** Swift 5.10, SwiftUI, UserDefaults, XCTest, Swift Package Manager.

## Global Constraints

- The switch appears immediately above `提示音量`.
- Missing stored state defaults to enabled.
- Muting affects automatic cues and all five preview buttons.
- Volume, sound profile, and custom choices remain editable and unchanged while muted.
- The choice persists across app restarts.

---

### Task 1: Persisted sound policy

**Files:**
- Modify: `Sources/Yingsheng/YingshengApp.swift`
- Create: `Tests/YingshengTests/SoundToggleTests.swift`

**Interfaces:**
- Produces: `BeaconModel.loadSoundEnabled(defaults:) -> Bool`, `BeaconModel.soundEnabled`, and a guarded `playCue(_:)`.

- [ ] **Step 1: Add failing tests for the default-on and persisted-off behavior**

```swift
func testSoundDefaultsToEnabled() {
    XCTAssertTrue(BeaconModel.loadSoundEnabled(defaults: makeDefaults()))
}

func testSoundLoadsPersistedDisabledValue() {
    let defaults = makeDefaults()
    defaults.set(false, forKey: "soundEnabled")
    XCTAssertFalse(BeaconModel.loadSoundEnabled(defaults: defaults))
}
```

- [ ] **Step 2: Run `swift test` and verify failure because `loadSoundEnabled` does not exist**
- [ ] **Step 3: Add the key, loader, published property, initialization, persistence, and cue guard**
- [ ] **Step 4: Run the available tests and `swift build`**

### Task 2: Menu interaction

**Files:**
- Modify: `Sources/Yingsheng/YingshengApp.swift`
- Modify: `README.md`

**Interfaces:**
- Consumes: `BeaconModel.soundEnabled`.
- Produces: the approved `Toggle("声音提醒", isOn: $model.soundEnabled)` and updated product documentation.

- [ ] **Step 1: Add a source audit that fails until the new Chinese toggle exists above `提示音量`**
- [ ] **Step 2: Implement the toggle in the approved position**
- [ ] **Step 3: Document the persistent mute behavior in the feature table**
- [ ] **Step 4: Run brand, Chinese UI, build, and diff checks**
- [ ] **Step 5: Commit, package, relaunch, and push to `yingsheng/main`**
