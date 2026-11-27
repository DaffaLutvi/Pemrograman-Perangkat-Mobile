enum WindowSize { compact, medium, expanded }

extension WindowSizeBreakpoints on WindowSize {
  static WindowSize fromWidth(double width) {
    if (width < 600) return WindowSize.compact;
    if (width < 840) return WindowSize.medium;
    return WindowSize.expanded;
  }
}
