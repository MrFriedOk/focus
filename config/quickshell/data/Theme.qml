pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Io

Singleton {
    id: root

    property bool dark: true
    property var data: JSON.parse("json/redMd3.json")
    property var md3: data.md3Roles
    //readonly property string path: Quickshell.shellPath("data/json/md3Palette.json")
    //readonly property color surface: dark ? "#1C1B1F" : "#FFFBFE"
    readonly property color outline: md3.outline
    readonly property color primary: md3.primary
    readonly property color secondary: md3.onPrimary
    readonly property color tertiary: md3.tertiary
    readonly property color surfaceVar: md3.surfaceVariant
    readonly property color error: md3.error
    readonly property color surfaceVarOn: md3.onSurfaceVariant
    readonly property color secondaryOn: md3.onSecondary
    readonly property color tertiaryOn: md3.onTertiary
    readonly property color surfaceOn: md3.onSurface
    readonly property color primaryOn: md3.onPrimary
}
