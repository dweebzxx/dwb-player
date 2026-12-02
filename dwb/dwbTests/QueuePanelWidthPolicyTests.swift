import XCTest

final class QueuePanelWidthPolicyTests: XCTestCase {

    private let accuracy: CGFloat = 0.0001

    // MARK: Default width (no custom fraction)

    func testDefaultWidthIsHalfTheMaximumFractionWithA200Floor() {
        XCTAssertEqual(QueuePanelWidthPolicy.width(contentWidth: 1600, customFraction: nil), 360, accuracy: accuracy)
        XCTAssertEqual(QueuePanelWidthPolicy.width(contentWidth: 1000, customFraction: nil), 225, accuracy: accuracy)
        XCTAssertEqual(QueuePanelWidthPolicy.width(contentWidth: 800, customFraction: nil), 200, accuracy: accuracy)
        XCTAssertEqual(QueuePanelWidthPolicy.width(contentWidth: 400, customFraction: nil), 200, accuracy: accuracy)
    }

    func testResetReturnsFromACustomWidthToTheDefault() throws {
        let custom = try XCTUnwrap(QueuePanelWidthPolicy.customFraction(forEdgeX: 100, contentWidth: 1600))
        XCTAssertEqual(QueuePanelWidthPolicy.width(contentWidth: 1600, customFraction: custom), 720, accuracy: accuracy)
        // Double-click and Home clear the custom fraction.
        XCTAssertEqual(QueuePanelWidthPolicy.width(contentWidth: 1600, customFraction: nil), 360, accuracy: accuracy)
        XCTAssertEqual(QueuePanelWidthPolicy.defaultWidth(contentWidth: 1600), 360, accuracy: accuracy)
    }

    // MARK: Maximum width

    func testMaximumWidthIs45PercentWithA260Floor() {
        XCTAssertEqual(QueuePanelWidthPolicy.maximumWidth(contentWidth: 1600), 720, accuracy: accuracy)
        XCTAssertEqual(QueuePanelWidthPolicy.maximumWidth(contentWidth: 500), 260, accuracy: accuracy)
    }

    // MARK: Clamping

    func testCustomFractionBelowMinimumClampsTo200() {
        XCTAssertEqual(QueuePanelWidthPolicy.width(contentWidth: 1000, customFraction: 0.05), 200, accuracy: accuracy)
    }

    func testCustomFractionAboveMaximumClampsToMaximum() {
        XCTAssertEqual(QueuePanelWidthPolicy.width(contentWidth: 1000, customFraction: 0.9), 450, accuracy: accuracy)
        XCTAssertEqual(QueuePanelWidthPolicy.width(contentWidth: 480, customFraction: 0.9), 260, accuracy: accuracy)
    }

    // MARK: Proportion across window resizes

    func testFractionIsKeptAcrossResize() {
        XCTAssertEqual(QueuePanelWidthPolicy.width(contentWidth: 1000, customFraction: 0.30), 300, accuracy: accuracy)
        XCTAssertEqual(QueuePanelWidthPolicy.width(contentWidth: 2000, customFraction: 0.30), 600, accuracy: accuracy)
        XCTAssertEqual(QueuePanelWidthPolicy.width(contentWidth: 600, customFraction: 0.30), 200, accuracy: accuracy)
    }

    func testCustomWidthSetAtTheMaximumKeepsItsProportionAcrossResize() throws {
        let fraction = try XCTUnwrap(QueuePanelWidthPolicy.customFraction(forEdgeX: 100, contentWidth: 1600))
        XCTAssertEqual(QueuePanelWidthPolicy.width(contentWidth: 1000, customFraction: fraction), 450, accuracy: accuracy)
        // 45% of 500 is under the 260 maximum there: the proportion is kept, not the maximum.
        XCTAssertEqual(QueuePanelWidthPolicy.width(contentWidth: 500, customFraction: fraction), 225, accuracy: accuracy)
    }

    // MARK: Drag position → stored fraction

    func testDragEndingAtMaximumStoresTheMaximum() throws {
        // Edge at 550 in a 1000 pt window is a 450 pt panel, the maximum.
        let fraction = try XCTUnwrap(QueuePanelWidthPolicy.customFraction(forEdgeX: 550, contentWidth: 1000))
        XCTAssertEqual(fraction, 0.45, accuracy: accuracy)
    }

    func testDragPastMaximumStoresTheMaximumNotTheDefault() throws {
        let fraction = try XCTUnwrap(QueuePanelWidthPolicy.customFraction(forEdgeX: 100, contentWidth: 1000))
        XCTAssertEqual(fraction, 0.45, accuracy: accuracy)
        XCTAssertEqual(QueuePanelWidthPolicy.width(contentWidth: 1000, customFraction: fraction), 450, accuracy: accuracy)
        // In a small window the maximum is the 260 floor.
        let small = try XCTUnwrap(QueuePanelWidthPolicy.customFraction(forEdgeX: 0, contentWidth: 500))
        XCTAssertEqual(small * 500, 260, accuracy: accuracy)
    }

    func testDragPastMinimumStoresFractionFor200() throws {
        let fraction = try XCTUnwrap(QueuePanelWidthPolicy.customFraction(forEdgeX: 950, contentWidth: 1000))
        XCTAssertEqual(fraction, 0.2, accuracy: accuracy)
        XCTAssertEqual(QueuePanelWidthPolicy.width(contentWidth: 1000, customFraction: fraction), 200, accuracy: accuracy)
    }

    func testDragInsideLimitsStoresItsFraction() throws {
        let fraction = try XCTUnwrap(QueuePanelWidthPolicy.customFraction(forEdgeX: 700, contentWidth: 1000))
        XCTAssertEqual(fraction, 0.3, accuracy: accuracy)
    }

    // MARK: Player formula and snap tolerance (§10.1)

    func testPlayerWidthUsesThePlayerBranchNotTheSkimGridOne() {
        // Skim and grid would give 280...360 (31%); the player gives max(260, 45%).
        XCTAssertEqual(QueuePanelWidthPolicy.maximumWidth(contentWidth: 1000), 450, accuracy: accuracy)
        XCTAssertEqual(QueuePanelWidthPolicy.maximumWidth(contentWidth: 1000),
                       DWBMetrics.queuePanelMaxWidth(contentWidth: 1000, isPlayer: true), accuracy: accuracy)
        XCTAssertNotEqual(QueuePanelWidthPolicy.maximumWidth(contentWidth: 1000),
                          DWBMetrics.queuePanelMaxWidth(contentWidth: 1000, isPlayer: false))
        XCTAssertEqual(QueuePanelWidthPolicy.maximumWidth(contentWidth: 400), 260, accuracy: accuracy)
    }

    func testSnapToleranceIsHalfAPoint() throws {
        XCTAssertEqual(DWBMetrics.queuePanelSnapTolerance, 0.5)
        // 449.6 pt is within 0.5 of the 450 maximum: it is stored as the maximum.
        let snapped = try XCTUnwrap(QueuePanelWidthPolicy.customFraction(forEdgeX: 1000 - 449.6, contentWidth: 1000))
        XCTAssertEqual(snapped * 1000, 450, accuracy: accuracy)
        // 449.4 pt is not.
        let kept = try XCTUnwrap(QueuePanelWidthPolicy.customFraction(forEdgeX: 1000 - 449.4, contentWidth: 1000))
        XCTAssertEqual(kept * 1000, 449.4, accuracy: accuracy)
    }

    func testHalfOfASmallMaximumStillClampsToTheMinimum() {
        // A 400 pt window has a 260 pt maximum; half of that is below 200 only when clamped.
        XCTAssertEqual(QueuePanelWidthPolicy.clampedWidth(130, contentWidth: 400), 200, accuracy: accuracy)
    }

    // MARK: Keyboard resize uses the drag's clamp and snap

    func testKeyboardWidenAndNarrowMoveByTenPoints() throws {
        let narrower = try XCTUnwrap(QueuePanelWidthPolicy.customFraction(afterResizingBy: -10, currentWidth: 300, contentWidth: 1000))
        XCTAssertEqual(narrower * 1000, 290, accuracy: accuracy)
        let wider = try XCTUnwrap(QueuePanelWidthPolicy.customFraction(afterResizingBy: 10, currentWidth: 300, contentWidth: 1000))
        XCTAssertEqual(wider * 1000, 310, accuracy: accuracy)
    }

    func testKeyboardNarrowingStopsAtTheMinimum() throws {
        let fraction = try XCTUnwrap(QueuePanelWidthPolicy.customFraction(afterResizingBy: -10, currentWidth: 205, contentWidth: 1000))
        XCTAssertEqual(fraction * 1000, 200, accuracy: accuracy)
        let stuck = try XCTUnwrap(QueuePanelWidthPolicy.customFraction(afterResizingBy: -10, currentWidth: 200, contentWidth: 1000))
        XCTAssertEqual(stuck * 1000, 200, accuracy: accuracy)
    }

    func testKeyboardWideningStopsAtTheMaximum() throws {
        let fraction = try XCTUnwrap(QueuePanelWidthPolicy.customFraction(afterResizingBy: 10, currentWidth: 445, contentWidth: 1000))
        XCTAssertEqual(fraction * 1000, 450, accuracy: accuracy)
        let stuck = try XCTUnwrap(QueuePanelWidthPolicy.customFraction(afterResizingBy: 10, currentWidth: 450, contentWidth: 1000))
        XCTAssertEqual(stuck * 1000, 450, accuracy: accuracy)
    }
}
