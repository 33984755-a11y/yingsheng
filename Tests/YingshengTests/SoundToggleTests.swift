import XCTest
@testable import Yingsheng

final class SoundToggleTests: XCTestCase {
    private func makeDefaults() -> UserDefaults {
        let suite = "SoundToggleTests.\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suite)!
        defaults.removePersistentDomain(forName: suite)
        return defaults
    }

    func testSoundDefaultsToEnabled() {
        XCTAssertTrue(BeaconModel.loadSoundEnabled(defaults: makeDefaults()))
    }

    func testSoundLoadsPersistedDisabledValue() {
        let defaults = makeDefaults()
        defaults.set(false, forKey: "soundEnabled")
        XCTAssertFalse(BeaconModel.loadSoundEnabled(defaults: defaults))
    }

    func testSoundLoadsPersistedEnabledValue() {
        let defaults = makeDefaults()
        defaults.set(true, forKey: "soundEnabled")
        XCTAssertTrue(BeaconModel.loadSoundEnabled(defaults: defaults))
    }
}
