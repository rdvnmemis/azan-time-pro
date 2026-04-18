import XCTest
@testable import AzanTimePro

final class TasbihViewModelTests: XCTestCase {
    func testInitialState() {
        let vm = TasbihViewModel()
        XCTAssertEqual(vm.count, 0)
        XCTAssertEqual(vm.targetCount, 33)
        XCTAssertEqual(vm.currentPhrase, "سبحان الله")
    }

    func testIncrement() {
        let vm = TasbihViewModel()
        vm.increment()
        XCTAssertEqual(vm.count, 1)

        for _ in 0..<32 {
            vm.increment()
        }
        XCTAssertEqual(vm.count, 33)
    }

    func testReset() {
        let vm = TasbihViewModel()
        vm.increment()
        vm.increment()
        vm.increment()
        XCTAssertEqual(vm.count, 3)

        vm.reset()
        XCTAssertEqual(vm.count, 0)
    }

    func testChangingPhrase() {
        let vm = TasbihViewModel()
        vm.currentPhrase = "الحمد لله"
        XCTAssertEqual(vm.currentPhrase, "الحمد لله")
    }

    func testChangingTarget() {
        let vm = TasbihViewModel()
        vm.targetCount = 99
        XCTAssertEqual(vm.targetCount, 99)
    }

    func testDefaultPhrases() {
        XCTAssertEqual(TasbihViewModel.defaultPhrases.count, 6)
        XCTAssertTrue(TasbihViewModel.defaultPhrases.contains("سبحان الله"))
        XCTAssertTrue(TasbihViewModel.defaultPhrases.contains("الحمد لله"))
        XCTAssertTrue(TasbihViewModel.defaultPhrases.contains("الله أكبر"))
    }

    func testIncrementBeyondTarget() {
        let vm = TasbihViewModel()
        vm.targetCount = 3
        for _ in 0..<5 {
            vm.increment()
        }
        XCTAssertEqual(vm.count, 5, "Counter should continue beyond target")
    }
}
