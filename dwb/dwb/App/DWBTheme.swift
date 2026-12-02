// dwb suite design system — AppKit reference (generated from tokens). sRGB, points.
import AppKit

enum DWBColor {
    static let canvas = NSColor(srgbRed: 0.118, green: 0.125, blue: 0.133, alpha: 1) // #1E2022
    static let surface = NSColor(srgbRed: 0.149, green: 0.161, blue: 0.173, alpha: 1) // #26292C
    static let surfaceElevated = NSColor(srgbRed: 0.188, green: 0.204, blue: 0.220, alpha: 1) // #303438
    static let surfaceSunken = NSColor(srgbRed: 0.098, green: 0.106, blue: 0.114, alpha: 1) // #191B1D
    static let gridLine = NSColor(srgbRed: 0.227, green: 0.247, blue: 0.267, alpha: 1) // #3A3F44
    static let border = NSColor(srgbRed: 0.306, green: 0.329, blue: 0.357, alpha: 1) // #4E545B
    static let borderStrong = NSColor(srgbRed: 0.502, green: 0.529, blue: 0.561, alpha: 1) // #80878F
    static let textPrimary = NSColor(srgbRed: 0.949, green: 0.933, blue: 0.914, alpha: 1) // #F2EEE9
    static let textSecondary = NSColor(srgbRed: 0.749, green: 0.769, blue: 0.788, alpha: 1) // #BFC4C9
    static let textTertiary = NSColor(srgbRed: 0.635, green: 0.659, blue: 0.682, alpha: 1) // #A2A8AE
    static let textDisabled = NSColor(srgbRed: 0.545, green: 0.569, blue: 0.596, alpha: 1) // #8B9198
    static let textOnFill = NSColor(srgbRed: 0.118, green: 0.125, blue: 0.133, alpha: 1) // #1E2022
    static let overlayHover = NSColor(srgbRed: 0.949, green: 0.933, blue: 0.914, alpha: 0.06) // #F2EEE9 @ 0.06
    static let overlaySelected = NSColor(srgbRed: 0.949, green: 0.933, blue: 0.914, alpha: 0.1) // #F2EEE9 @ 0.1
    static let overlayPressed = NSColor(srgbRed: 0.949, green: 0.933, blue: 0.914, alpha: 0.14) // #F2EEE9 @ 0.14
    static let backingChrome = NSColor(srgbRed: 0.118, green: 0.125, blue: 0.133, alpha: 0.88) // #1E2022 @ 0.88
    static let backingHUD = NSColor(srgbRed: 0.118, green: 0.125, blue: 0.133, alpha: 0.92) // #1E2022 @ 0.92
    static let backingTitle = NSColor(srgbRed: 0.118, green: 0.125, blue: 0.133, alpha: 0.8) // #1E2022 @ 0.8
    static let hairline = NSColor(srgbRed: 0.949, green: 0.933, blue: 0.914, alpha: 0.1) // #F2EEE9 @ 0.1
    static let track = NSColor(srgbRed: 0.949, green: 0.933, blue: 0.914, alpha: 0.18) // #F2EEE9 @ 0.18
    static let tick = NSColor(srgbRed: 0.949, green: 0.933, blue: 0.914, alpha: 0.55) // #F2EEE9 @ 0.55
    static let paneIdleBorder = NSColor(srgbRed: 0.949, green: 0.933, blue: 0.914, alpha: 0.12) // #F2EEE9 @ 0.12
    static let paneSelectedBorder = NSColor(srgbRed: 0.949, green: 0.933, blue: 0.914, alpha: 0.4) // #F2EEE9 @ 0.4
    static let successText = NSColor(srgbRed: 0.502, green: 0.769, blue: 0.596, alpha: 1) // #80C498
    static let successFill = NSColor(srgbRed: 0.314, green: 0.596, blue: 0.439, alpha: 1) // #509870
    static let cautionText = NSColor(srgbRed: 0.878, green: 0.753, blue: 0.376, alpha: 1) // #E0C060
    static let cautionFill = NSColor(srgbRed: 0.753, green: 0.565, blue: 0.188, alpha: 1) // #C09030
    static let errorText = NSColor(srgbRed: 0.878, green: 0.596, blue: 0.533, alpha: 1) // #E09888
    static let errorFill = NSColor(srgbRed: 0.784, green: 0.408, blue: 0.345, alpha: 1) // #C86858
    static let tealOnDark = NSColor(srgbRed: 0.588, green: 0.784, blue: 0.816, alpha: 1) // #96C8D0
    static let tealFillDark = NSColor(srgbRed: 0.282, green: 0.561, blue: 0.627, alpha: 1) // #488FA0
    static let periOnDark = NSColor(srgbRed: 0.565, green: 0.627, blue: 0.863, alpha: 1) // #90A0DC
    static let periFillDark = NSColor(srgbRed: 0.439, green: 0.502, blue: 0.776, alpha: 1) // #7080C6
    static let orangeOnDark = NSColor(srgbRed: 0.910, green: 0.541, blue: 0.282, alpha: 1) // #E88A48
    static let orangeFillDark = NSColor(srgbRed: 0.800, green: 0.416, blue: 0.188, alpha: 1) // #CC6A30
}

struct DWBTheme {
    let accentText: NSColor, accentFill: NSColor, markerPrimary: NSColor, markerSecondary: NSColor
    var accentSolid: NSColor { accentText }
    var accentTint: NSColor { accentFill.withAlphaComponent(0.18) }
    var accentTintStrong: NSColor { accentFill.withAlphaComponent(0.28) }
    func focusRing(increaseContrast: Bool) -> NSColor { increaseContrast ? accentText : accentFill }
    static let player = DWBTheme(accentText: DWBColor.periOnDark, accentFill: DWBColor.periFillDark, markerPrimary: DWBColor.orangeOnDark, markerSecondary: DWBColor.tealOnDark)
    static let skim = DWBTheme(accentText: DWBColor.tealOnDark, accentFill: DWBColor.tealFillDark, markerPrimary: DWBColor.periOnDark, markerSecondary: DWBColor.orangeOnDark)
    static let grid = DWBTheme(accentText: DWBColor.orangeOnDark, accentFill: DWBColor.orangeFillDark, markerPrimary: DWBColor.tealOnDark, markerSecondary: DWBColor.periOnDark)
}

enum DWBMetrics {
    static let railHeight: CGFloat = 68, railButton: CGFloat = 30, railButtonPrimary: CGFloat = 36
    // Optical rail icon scale (D16) — replaces flat railIcon 15.
    static let railIconUtility: CGFloat = 11, railIconVolume: CGFloat = 12, railIconSkip: CGFloat = 13, railIconPrimary: CGFloat = 17
    static let scrubberTrack: CGFloat = 2, scrubberRange: CGFloat = 4, knob: CGFloat = 6, knobEmphasized: CGFloat = 8
    static let queueRowHeight: CGFloat = 56, queueRowInset: CGFloat = 4, queueHeaderHeight: CGFloat = 52
    static let settingsSize = NSSize(width: 820, height: 550), settingsMinSize = NSSize(width: 760, height: 500)
    static let sidebarWidth: CGFloat = 188, sidebarRow: CGFloat = 32, labelColumn: CGFloat = 156, contentMax: CGFloat = 620
    static let insets = NSEdgeInsets(top: 54, left: 30, bottom: 28, right: 26), columnGap: CGFloat = 14, rowGap: CGFloat = 13, sectionGap: CGFloat = 26
    static let radiusTag: CGFloat = 3, radiusKey: CGFloat = 4, radiusBanner: CGFloat = 5, radiusControl: CGFloat = 6, radiusRow: CGFloat = 8, radiusCard: CGFloat = 10, radiusPill: CGFloat = 12
    static let focusWidth: CGFloat = 2, focusWidthIC: CGFloat = 3, locatorWidth: CGFloat = 3
    static let disabledAlpha: CGFloat = 0.32
    // Gap-analysis additions (2026-10-03)
    static let queueRowDense: CGFloat = 32, dropLine: CGFloat = 2, dropRing: CGFloat = 8, playNextTag: CGFloat = 16
    static let renameSheetWidth: CGFloat = 400, batchSheetWidth: CGFloat = 420, sheetFieldHeight: CGFloat = 24
    static let statusHUDMinHeight: CGFloat = 44, hudBottomOffset: CGFloat = 132
    static let paneChip: CGFloat = 22, paneChipGap: CGFloat = 4, paneSpinner: CGFloat = 28
    /// Player window minimum frame width: one third of a 1280 pt wide screen fits a window.
    static let playerWindowMinWidth: CGFloat = 400
    static let skimStripHeight: CGFloat = 54, skimWindowMinWidth: CGFloat = 980, skimRestoreHandle = NSSize(width: 30, height: 20)
    static let prefixSwatch: CGFloat = 8, aboutIcon: CGFloat = 96, aboutTitle: CGFloat = 26
    // Queue panel (active look, 2026-11-11) — tokens-and-specs §10. Colors come from DWBColor / DWBTheme; no new color tokens.
    // Panel (§10.1): surface, 1pt border leading edge, list padding 0 / 6 / 12. Compact below queueCompactBelow.
    static let queuePanelMinWidth: CGFloat = 200, queueCompactBelow: CGFloat = 390
    // Width, the apps' resize rule. player: default max(200, 22.5%), maximum max(260, 45%).
    // skim and grid: 31% clamped to 280–360, both the default and the maximum.
    static let queuePanelPlayerFraction: CGFloat = 0.45, queuePanelPlayerFloor: CGFloat = 260
    static let queuePanelPlayerDefaultFraction: CGFloat = 0.225   // the player default's floor is queuePanelMinWidth
    static let queuePanelSkimGridFraction: CGFloat = 0.31, queuePanelSkimGridFloor: CGFloat = 280, queuePanelSkimGridCeiling: CGFloat = 360
    static let queuePanelSnapTolerance: CGFloat = 0.5
    static let queueListSidePadding: CGFloat = 6, queueListBottomPadding: CGFloat = 12
    static let queueDividerHitWidth: CGFloat = 8 /* 4 each side */, queueDividerLine: CGFloat = 2, queueDividerLineAlpha: CGFloat = 0.7, queueDividerKeyStep: CGFloat = 10
    /// Maximum queue width for a window content width (§10.1). `isPlayer` false = skim / grid, where it is also the default.
    static func queuePanelMaxWidth(contentWidth: CGFloat, isPlayer: Bool) -> CGFloat {
        isPlayer ? max(queuePanelPlayerFloor, contentWidth * queuePanelPlayerFraction)
                 : min(queuePanelSkimGridCeiling, max(queuePanelSkimGridFloor, contentWidth * queuePanelSkimGridFraction))
    }
    // Header (§10.2): 52 tall, no title, 1pt gridLine bottom.
    static let queueHeaderInset: CGFloat = 12, queueHeaderInsetCompact: CGFloat = 7, queueHeaderGap: CGFloat = 4
    static let queueSearchHeight: CGFloat = 28, queueSearchRadius: CGFloat = 6, queueHeaderButton: CGFloat = 28, queueHeaderButtonCompactWidth: CGFloat = 24, queueHeaderButtonRadius: CGFloat = 5
    static let queueSortLabelMaxWidth: CGFloat = 120
    // Sections (§10.3): label block and empty note, 6 inset.
    static let queueSectionHeight: CGFloat = 28, queueSectionInset: CGFloat = 6
    // Rows (§10.4): flat row and the playing card (48 card + 4 gap = queuePlayingRowHeight).
    static let queueFlatRowHeight: CGFloat = 44, queueFlatRowRadius: CGFloat = 6, queueRowTrailingMargin: CGFloat = 4, queueRowTextInset: CGFloat = 5, queueRowTextInsetFailed: CGFloat = 27, queueRowTextTrailing: CGFloat = 10
    static let queueRowSeparator: CGFloat = 0.5, queueRowSeparatorInsetLeading: CGFloat = 5, queueRowSeparatorInsetTrailing: CGFloat = 7
    static let queuePlayingRowHeight: CGFloat = 52, queuePlayingCardHeight: CGFloat = 48, queuePlayingCardGap: CGFloat = 4, queuePlayingCardRadius: CGFloat = 7
    static let queuePlayingBar: CGFloat = 3, queuePlayingGlyph: CGFloat = 13, queuePlayingGlyphLeading: CGFloat = 14, queuePlayingTextInset: CGFloat = 37, queuePlayingEdge: CGFloat = 0.5
    static let queueRowNameLine: CGFloat = 18, queueRowNameGap: CGFloat = 6, queueRowDragAlpha: CGFloat = 0.4
    /// Middle truncation (§10.4): characters kept after the ellipsis = min(9, kept count / 2).
    static let queueNameTailMax = 9
    // Footer (§10.5): 78 tall, canvas, 1pt gridLine top. Row 1 = 39 incl. its 1pt rule; row 2 = 38.
    static let queueFooterHeight: CGFloat = 78, queueActionRowHeight: CGFloat = 39, queueStatusRowHeight: CGFloat = 38
    static let queueCellDivider = NSSize(width: 0.5, height: 18), queueCellDividerTop: CGFloat = 10, queueCellIcon: CGFloat = 15
    static let queueMarkerStateMark: CGFloat = 4, queueMarkerStateInset: CGFloat = 7, queueFooterDisabledAlpha: CGFloat = 0.4
    /// Footer cell hover / pressed: DWBColor.textPrimary at these alphas (from the study; not yet color tokens).
    static let queueCellHoverAlpha: CGFloat = 0.035, queueCellPressedAlpha: CGFloat = 0.075
    /// Status row columns: Rescan · total · Clear queue (compact hides the button labels).
    static let queueStatusColumns: (leading: CGFloat, trailing: CGFloat) = (100, 110), queueStatusColumnsCompact: (leading: CGFloat, trailing: CGFloat) = (34, 34)
    /// The total shortens until it fits the cell width minus this (§10.5).
    static let queueTotalFitInset: CGFloat = 16
    // Empty states (§10.6) and sort menu (§10.7).
    // Empty queue: faded app icon, then 10 · title · 6 · detail (max 320) · 10 · outlined pill 26 r12.
    static let queueEmptyIcon: CGFloat = 96, queueEmptyIconAlpha: CGFloat = 0.32, queueEmptyIconSaturation: CGFloat = 0.6
    static let queueEmptyIconToTitle: CGFloat = 10, queueEmptyTitleToDetail: CGFloat = 6, queueEmptyDetailToButton: CGFloat = 10, queueEmptyDetailMaxWidth: CGFloat = 320, queueEmptyPill: CGFloat = 26
    // No search results / no bookmarks: glyph circle column.
    static let queueEmptyCircle: CGFloat = 44, queueEmptyGlyph: CGFloat = 18, queueEmptyGap: CGFloat = 13, queueEmptyPadding: CGFloat = 15, queueEmptyButtonRadius: CGFloat = 5
    static let queueSortMenuWidth: CGFloat = 190, queueRowMenuWidth: CGFloat = 200, queueSortMenuOffset: CGFloat = 4
    // Fullscreen queue card (2026-11-23) — tokens-and-specs §10.9. The same queue panel content, floated over the
    // fullscreen video. Same rule in all three apps. Colors: no new tokens (surface / canvas inside, DWBColor.border edge,
    // borderStrong under Increase Contrast). No resize divider; the card does not read or write the side panel's custom width.
    static let queueCardInset: CGFloat = 16          // trailing and top (top of the safe content area)
    static let queueCardRailGap: CGFloat = 12        // bottom edge sits railHeight + this above the screen bottom, rail shown or hidden
    static let queueCardWidthFraction: CGFloat = 0.30, queueCardMinWidth: CGFloat = 360, queueCardMaxWidth: CGFloat = 440
    static let queueCardRadius: CGFloat = 10 /* = radiusCard */, queueCardEdge: CGFloat = 1
    /// Shadow = the popover shadow: black 0.50, blur 32, 12 down (AppKit layer: shadowOffset (0, -12), shadowRadius 16).
    static let queueCardShadowAlpha: CGFloat = 0.5, queueCardShadowBlur: CGFloat = 32, queueCardShadowOffsetY: CGFloat = 12
    /// Card width for a fullscreen content width (§10.9): 30% clamped to 360–440, never wider than the content minus both insets.
    static func queueCardWidth(contentWidth: CGFloat) -> CGFloat {
        min(contentWidth - 2 * queueCardInset, min(queueCardMaxWidth, max(queueCardMinWidth, contentWidth * queueCardWidthFraction)))
    }
    /// Card frame in a fullscreen content view (AppKit, origin bottom-left). `bounds` = the safe content area.
    static func queueCardFrame(in bounds: NSRect) -> NSRect {
        let w = queueCardWidth(contentWidth: bounds.width)
        let y = bounds.minY + railHeight + queueCardRailGap
        return NSRect(x: bounds.maxX - queueCardInset - w, y: y, width: w, height: max(0, bounds.maxY - queueCardInset - y))
    }
    /// The open stage while the card shows: the full-height area left of the card and one inset gap. Stage overlays
    /// (title overlay, failure message, undo toast, volume / audio sync / status HUDs, recovery card, drop zone) center in
    /// and cap their width to this rect instead of the full screen. The video and grid panes keep the full screen.
    static func queueCardOpenStage(in bounds: NSRect) -> NSRect {
        let card = queueCardFrame(in: bounds)
        return NSRect(x: bounds.minX, y: bounds.minY, width: max(0, card.minX - queueCardInset - bounds.minX), height: bounds.height)
    }
}

enum DWBRailIcon {
    /// Optical point size for a rail symbol (D16).
    static func size(for symbol: String, primary: Bool = false) -> CGFloat {
        if primary { return DWBMetrics.railIconPrimary }
        if symbol.hasPrefix("speaker") || symbol == "ellipsis" { return DWBMetrics.railIconVolume }
        if ["gobackward", "goforward", "backward.end", "forward.end", "backward.frame", "forward.frame"].contains(where: symbol.hasPrefix) { return DWBMetrics.railIconSkip }
        return DWBMetrics.railIconUtility
    }
}

enum DWBMotion {
    static let hover: TimeInterval = 0.12, fade: TimeInterval = 0.18, rail: TimeInterval = 0.25
    /// Fullscreen queue card open / close (§10.9): an opacity fade only (no slide), ease-out. 0 under Reduce Motion.
    static let queueCard: TimeInterval = 0.18
    static let volumeHold: TimeInterval = 1.25, scaleHUDHold: TimeInterval = 1.25, windowLimitHold: TimeInterval = 2.5, audioPulse: TimeInterval = 1.6, syncHold: TimeInterval = 1.8, failureHold: TimeInterval = 3.0, locatorHold: TimeInterval = 2.0
    static func duration(_ d: TimeInterval, reduceMotion: Bool) -> TimeInterval { reduceMotion ? 0 : d }
}
