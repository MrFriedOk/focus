pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Io

Singleton {
    id: root

    property bool dark: true
    property var data: JSON.parse(file.text())
    property var md3: data.md3Roles
    readonly property color surface: md3.surface
    readonly property color outline: md3.outline
    readonly property color primary: md3.primary
    readonly property color secondary: data.secondary
    readonly property color tertiary: data.tertiary
    readonly property color surfaceVar: md3.surfaceVariant
    readonly property color error: md3.error
    readonly property color surfaceVarOn: md3.onSurfaceVariant
    readonly property color secondaryOn: md3.onSecondary
    readonly property color tertiaryOn: md3.onTertiary
    readonly property color surfaceOn: md3.onSurface
    readonly property color primaryOn: md3.onPrimary
    readonly property color errorOn: md3.onError
    readonly property color primaryContainer: md3.primaryContainer
    readonly property color secondaryContainer: md3.secondaryContainer
    readonly property color tertiaryContainer: md3.tertiaryContainer
    readonly property color primaryContainerOn: md3.onPrimaryContaine
    readonly property color secondaryContainerOn: md3.onSecondaryContainer
    readonly property color tertiaryContainerOn: md3.onTertiaryContainer
    readonly property color errorContainer: md3.errorContainer
    readonly property color errorContainerOn: md3.onErrorContainer

    function alpha(col: color, a: real) : color {
        let new_col = (col.r, col.g, col.b, a);
        return Qt.rgba(new_col);
    }

    FileView {
        id: file

        path: Quickshell.shellPath("data/json/blueMd3Dark.json")
        blockLoading: true
    }
    //readonly property string path: Quickshell.shellPath("data/json/md3Palette.json")

}
