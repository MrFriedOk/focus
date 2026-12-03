pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Io

Singleton {
    id: root

    property bool dark: true
		readonly property var data: JSON.parse(file.text())
		readonly property var lightO: data.schemes.light
		readonly property var darkO: data.schemes.dark
    readonly property var md3: data.md3Roles
    readonly property color surface: dark ? parseCol(data.schemes.dark.surface) : parseCol(data.schemes.light.surface)
    readonly property color outline: dark ? parseCol(data.schemes.dark.outline) : parseCol(data.schemes.light.outline)
    readonly property color primary: dark ? parseCol(data.schemes.dark.primary) : parseCol(data.schemes.light.primary)
    readonly property color secondary: dark ? parseCol(data.schemes.dark.secondary) : parseCol(data.schemes.light.secondary)
    readonly property color tertiary: dark ? parseCol(data.schemes.dark.tertiary) : parseCol(data.schemes.light.tertiary)
    readonly property color surfaceVar: dark ? parseCol(data.schemes.dark.surface_variant) : parseCol(data.schemes.light.surface_variant)
    readonly property color error: dark ? parseCol(darkO.error) : parseCol(lightO.error)
    readonly property color surfaceVarOn: dark ? parseCol(darkO.on_surface_variant) : parseCol(lightO.on_surface_variant)
    readonly property color secondaryOn: dark ? parseCol(darkO.on_secondary) : parseCol(lightO.on_secondary)
    readonly property color tertiaryOn: dark ? parseCol(darkO.on_tertiary) : parseCol(lightO.on_tertiary)
    readonly property color surfaceOn: dark ? parseCol(darkO.on_surface) : parseCol(lightO.on_surface)
    readonly property color primaryOn: dark ? parseCol(darkO.on_primary) : parseCol(lightO.on_primary)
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

			function parseCol(object: var): color {
				//console.log(object.red,object.green,object.blue);
				return Qt.rgba(object.red/255,object.green/255,object.blue/255);
			}

    FileView {
        id: file

        path: Quickshell.shellPath("data/json/md3Generated.json")
        blockLoading: true
    }
    //readonly property string path: Quickshell.shellPath("data/json/md3Palette.json")

}
