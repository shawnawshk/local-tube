import CoreGraphics

/// Sizes on the watch page. The window can be any size; the player is the biggest one that fits it.
enum WatchLayout {
    /// Outer padding; also the divider's width.
    static let padding: CGFloat = 24
    static let infoSpacing: CGFloat = 12

    /// The player's column: how wide the player gets when the window's height doesn't hold it back.
    static func playerWidth(contentWidth: CGFloat, showsList: Bool, theater: Bool, listFraction: Double) -> CGFloat {
        if theater { return contentWidth }
        let inner = contentWidth - padding * 2
        guard showsList else { return inner }
        let available = inner - padding
        return available - SplitLayout.listWidth(fraction: listFraction, available: available)
    }

    /// The biggest player that fits with the info block under it: 16:9, narrower than its column when the
    /// window is short. Theater mode always spans the whole width; the video gets black bars instead.
    static func playerSize(contentWidth: CGFloat, contentHeight: CGFloat, showsList: Bool, theater: Bool,
                           listFraction: Double, infoHeight: CGFloat) -> CGSize {
        let width = playerWidth(contentWidth: contentWidth, showsList: showsList, theater: theater,
                                listFraction: listFraction)
        let room = contentHeight - (theater ? 0 : padding) - infoSpacing - infoHeight - padding
        let height = max(min(width * 9 / 16, room), 0)
        return CGSize(width: theater ? width : height * 16 / 9, height: height)
    }

    /// Share of a tall window's spare height that goes above the player; a bit under half sits steadier
    /// than dead center.
    static let spareAbove: CGFloat = 0.4

    /// How far the player + info block moves down when the window is taller than it needs.
    static func topOffset(contentHeight: CGFloat, playerHeight: CGFloat, theater: Bool, infoHeight: CGFloat) -> CGFloat {
        let used = (theater ? 0 : padding) + playerHeight + infoSpacing + infoHeight + padding
        return max(contentHeight - used, 0) * spareAbove
    }
}
