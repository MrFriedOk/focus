pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Io

Singleton {
    id: root

    property bool dark: true
    readonly property var data: JSON.parse(file.text())
    readonly property var md3: data.md3Roles
    readonly property color surface: md3.surface
    readonly property color outline: md3.outline
    readonly property color primary: dark ? parseCol(data.schemes.dark.primary) : parseCol(data.schemes.light.primary)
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
    readonly property color primaryContainerOn: md3.onPrimaryContainer
    readonly property color secondaryContainerOn: md3.onSecondaryContainer
    readonly property color tertiaryContainerOn: md3.onTertiaryContainer
    readonly property color errorContainer: md3.errorContainer
    readonly property color errorContainerOn: md3.onErrorContainer

    function alpha(col: color, a: real) : color {
        return Qt.rgba(col.r, col.g, col.b, a);
			}

			function parseCol(object: var): string {
				const ints = new Uint8Array([object.r,object.g,object.b]);
				const hex = "#" + ints.map((x) => x.toString(16).padStart(2,"0")).join(""); //join is to join new values with noting, makes a hex
				console.log(hex)
			}

    FileView {
        id: file

        path: Quickshell.shellPath("data/json/md3Generated.json")
        blockLoading: true
    }
    //readonly property string path: Quickshell.shellPath("data/json/md3Palette.json")

}
