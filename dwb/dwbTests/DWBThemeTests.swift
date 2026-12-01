import AppKit
import XCTest

final class DWBThemeTests: XCTestCase {
    func testPlayerThemeUsesApprovedRoles() {
        XCTAssertEqual(DWBTheme.player.markerPrimary, DWBColor.orangeOnDark)
        XCTAssertEqual(DWBTheme.player.markerSecondary, DWBColor.tealOnDark)
        XCTAssertEqual(DWBTheme.player.accentText, DWBColor.periOnDark)
    }

    func testPlayerWindowMinimumWidthFitsOneThirdOfA1280PointScreen() {
        XCTAssertEqual(DWBMetrics.playerWindowMinWidth, 400)
        XCTAssertLessThanOrEqual(DWBMetrics.playerWindowMinWidth, 1280.0 / 3.0)
    }

    func testTextAndFillContrastMeetDesignSystemThresholds() {
        let textStops = [DWBColor.tealOnDark, DWBColor.periOnDark, DWBColor.orangeOnDark, DWBColor.successText, DWBColor.cautionText, DWBColor.errorText]
        for text in textStops {
            for surface in [DWBColor.canvas, DWBColor.surface, DWBColor.surfaceElevated] {
                XCTAssertGreaterThanOrEqual(contrastRatio(text, surface), 4.5)
            }
        }
        for fill in [DWBColor.tealFillDark, DWBColor.periFillDark, DWBColor.orangeFillDark] {
            XCTAssertGreaterThanOrEqual(contrastRatio(fill, DWBColor.surface), 3.0)
        }
    }

    func testRailIconScaleFollowsTheOpticalSizes() {
        // 9.1: utility 11, volume and More 12, skip and step 13, primary 17.
        XCTAssertEqual(DWBRailIcon.size(for: "square.split.2x1"), 11)
        XCTAssertEqual(DWBRailIcon.size(for: "shuffle"), 11)
        XCTAssertEqual(DWBRailIcon.size(for: "repeat.1"), 11)
        XCTAssertEqual(DWBRailIcon.size(for: "bookmark.fill"), 11)
        XCTAssertEqual(DWBRailIcon.size(for: "pip.enter"), 11)
        XCTAssertEqual(DWBRailIcon.size(for: "pip.exit"), 11)
        XCTAssertEqual(DWBRailIcon.size(for: "arrow.up.left.and.arrow.down.right"), 11)
        XCTAssertEqual(DWBRailIcon.size(for: "arrow.down.right.and.arrow.up.left"), 11)
        XCTAssertEqual(DWBRailIcon.size(for: "speaker.wave.2.fill"), 12)
        XCTAssertEqual(DWBRailIcon.size(for: "speaker.slash.fill"), 12)
        XCTAssertEqual(DWBRailIcon.size(for: "ellipsis"), 12)
        XCTAssertEqual(DWBRailIcon.size(for: "gobackward.10"), 13)
        XCTAssertEqual(DWBRailIcon.size(for: "goforward"), 13)
        XCTAssertEqual(DWBRailIcon.size(for: "backward.end.fill"), 13)
        XCTAssertEqual(DWBRailIcon.size(for: "forward.end.fill"), 13)
        XCTAssertEqual(DWBRailIcon.size(for: "play.fill", primary: true), 17)
        XCTAssertEqual(DWBRailIcon.size(for: "pause.fill", primary: true), 17)
    }

    func testHandoffMetricsAndHoldTimes() {
        XCTAssertEqual(DWBMetrics.queueRowDense, 32)
        XCTAssertEqual(DWBMetrics.renameSheetWidth, 400)
        XCTAssertEqual(DWBMetrics.batchSheetWidth, 420)
        XCTAssertEqual(DWBMotion.scaleHUDHold, 1.25)
        XCTAssertEqual(DWBMotion.windowLimitHold, 2.5)
    }

    private func contrastRatio(_ first: NSColor, _ second: NSColor) -> CGFloat {
        let firstLuminance = relativeLuminance(first)
        let secondLuminance = relativeLuminance(second)
        return (max(firstLuminance, secondLuminance) + 0.05) / (min(firstLuminance, secondLuminance) + 0.05)
    }

    // MARK: - Fullscreen queue card (§10.9)

    func testQueueCardWidthIsThirtyPercentClampedAndNeverWiderThanTheScreenMinus32() {
        XCTAssertEqual(DWBMetrics.queueCardWidth(contentWidth: 1200), 360, accuracy: 0.0001)   // minimum
        XCTAssertEqual(DWBMetrics.queueCardWidth(contentWidth: 1300), 390, accuracy: 0.0001)   // 30%
        XCTAssertEqual(DWBMetrics.queueCardWidth(contentWidth: 1728), 440, accuracy: 0.0001)   // maximum
        XCTAssertEqual(DWBMetrics.queueCardWidth(contentWidth: 380), 348, accuracy: 0.0001)    // screen minus 32
    }

    func testQueueCardFrameSitsTopRightAndEndsTwelveAboveTheRail() {
        let bounds = NSRect(x: 0, y: 0, width: 1728, height: 1117)
        let frame = DWBMetrics.queueCardFrame(in: bounds)
        XCTAssertEqual(frame.width, 440, accuracy: 0.0001)
        XCTAssertEqual(bounds.maxX - frame.maxX, 16, accuracy: 0.0001)                            // right edge 16 in
        XCTAssertEqual(bounds.maxY - frame.maxY, 16, accuracy: 0.0001)                            // top 16 below the top
        XCTAssertEqual(frame.minY, DWBMetrics.railHeight + 12, accuracy: 0.0001)                  // bottom = rail + 12
        XCTAssertEqual(frame.height, 1117 - 16 - 80, accuracy: 0.0001)
    }

    func testQueueCardFrameFollowsTheSafeContentAreaBelowACameraHousing() {
        // A notched display: the safe area starts below the housing, so the card's top does too.
        let safe = NSRect(x: 0, y: 0, width: 1728, height: 1117 - 32)
        let frame = DWBMetrics.queueCardFrame(in: safe)
        XCTAssertEqual(safe.maxY - frame.maxY, 16, accuracy: 0.0001)
        XCTAssertEqual(frame.minY, 80, accuracy: 0.0001)
    }

    func testQueueCardFrameNeverGoesNegativeInAShortArea() {
        let frame = DWBMetrics.queueCardFrame(in: NSRect(x: 0, y: 0, width: 1200, height: 90))
        XCTAssertEqual(frame.height, 0, accuracy: 0.0001)
    }

    func testQueueCardOpenStageIsFullHeightAndEndsOneInsetLeftOfTheCard() {
        let bounds = NSRect(x: 0, y: 0, width: 1728, height: 1117)
        let card = DWBMetrics.queueCardFrame(in: bounds)
        let stage = DWBMetrics.queueCardOpenStage(in: bounds)
        XCTAssertEqual(stage.minX, 0, accuracy: 0.0001)
        XCTAssertEqual(stage.minY, bounds.minY, accuracy: 0.0001)
        XCTAssertEqual(stage.height, bounds.height, accuracy: 0.0001)                             // full height
        XCTAssertEqual(card.minX - stage.maxX, 16, accuracy: 0.0001)                              // ends 16 left of the card
        XCTAssertEqual(stage.width, 1728 - 16 - 440 - 16, accuracy: 0.0001)
    }

    func testQueueCardSurfaceAndMotionValuesMatchTheDesignSystem() {
        XCTAssertEqual(DWBMetrics.queueCardRadius, 10)
        XCTAssertEqual(DWBMetrics.queueCardEdge, 1)
        XCTAssertEqual(DWBMetrics.queueCardShadowAlpha, 0.5)
        XCTAssertEqual(DWBMetrics.queueCardShadowBlur, 32)
        XCTAssertEqual(DWBMetrics.queueCardShadowOffsetY, 12)
        XCTAssertEqual(DWBMotion.queueCard, 0.18, accuracy: 0.0001)
        XCTAssertEqual(DWBMotion.duration(DWBMotion.queueCard, reduceMotion: true), 0)
        XCTAssertEqual(DWBMotion.duration(DWBMotion.queueCard, reduceMotion: false), 0.18, accuracy: 0.0001)
    }

    private func relativeLuminance(_ color: NSColor) -> CGFloat {
        guard let rgb = color.usingColorSpace(.sRGB) else {
            XCTFail("Expected an sRGB color")
            return 0
        }
        func linear(_ component: CGFloat) -> CGFloat {
            component <= 0.04045 ? component / 12.92 : pow((component + 0.055) / 1.055, 2.4)
        }
        return 0.2126 * linear(rgb.redComponent) + 0.7152 * linear(rgb.greenComponent) + 0.0722 * linear(rgb.blueComponent)
    }
}
