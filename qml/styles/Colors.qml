pragma Singleton
import QtQuick 2.15

QtObject {
    // Brand colors
    readonly property color primaryDark: "#c92a2a"

    // Background
    readonly property color background: "#0a0e1a"

    // Text
    readonly property color textPrimary: "#ffffff"
    readonly property color textSecondary: "#9ca3af"
    readonly property color textTertiary: '#a5aab3'

    // Border
    readonly property color borderPrimary: "#ffffff"
    readonly property color borderSecondary: "#50ffffff"

    // Status
    readonly property color success: "#4caf50"
    readonly property color warning: "#ffc107"
    readonly property color error: "#f44336"
    readonly property color info: "#2196F3"
}
