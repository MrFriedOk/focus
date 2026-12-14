pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Io

Singleton {
    id: root

		property alias dark: adapter.dark
		readonly property var data: JSON.parse(file.text())
		readonly property var lightO: data.schemes.light
		readonly property var darkO: data.schemes.dark
    //readonly property var md3: data.md3Roles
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
    readonly property color errorOn: dark ? parseCol(darkO.on_error) : parseCol(lightO.on_error)
    readonly property color primaryContainer: dark ? parseCol(darkO.primary_container) : parseCol(lightO.primary_container)
    readonly property color secondaryContainer: dark ? parseCol(darkO.secondary_container) : parseCol(lightO.secondary_container)
    readonly property color tertiaryContainer: dark ? parseCol(darkO.tertiary_container) : parseCol(lightO.tertiary_container)
    readonly property color primaryContainerOn: dark ? parseCol(darkO.on_primary_container) : parseCol(lightO.on_primary_container)
		readonly property color secondaryContainerOn: dark ? parseCol(darkO.on_secondary_container) : parseCol(lightO.on_secondary_container)
    readonly property color tertiaryContainerOn: dark ? parseCol(darkO.on_tertiary_container) : parseCol(lightO.on_tertiary_container)
    readonly property color errorContainer: dark ? parseCol(darkO.error_container) : parseCol(lightO.error_container)
		readonly property color errorContainerOn: dark ? parseCol(darkO.on_error_container) : parseCol(lightO.on_error_container)
		readonly property color surfaceContainerLow: dark ? parseCol(darkO.surface_container_low) : parseCol(lightO.surface_container_low)
		readonly property color surfaceContainer: dark ? parseCol(darkO.surface_container) : parseCol(lightO.surface_container)
		readonly property color surfaceContainerHigh: dark ? parseCol(darkO.surface_container_high) : parseCol(lightO.surface_container_high)
		readonly property color surfaceContainerHighest: dark ? parseCol(darkO.surface_container_highest) : parseCol(lightO.surface_container_highest)

    function alpha(col: color, a: real) : color {
        return Qt.rgba(col.r, col.g, col.b, a);
			}

			function parseCol(object: var): color {
				//console.log(object.red,object.green,object.blue);
				return Qt.rgba(object.red/255,object.green/255,object.blue/255);
			}
		
		FileView{
			id: mode

			path: Quickshell.shellPath("data/json/mode.json")
			blockLoading: true
			watchChanges: true
			onFileChanged: this.reload()
			onAdapterUpdated: writeAdapter()

			adapter: JsonAdapter {
				id: adapter

    property bool dark: true
			}
		}

    FileView {
        id: file

        path: Quickshell.shellPath("data/json/md3Generated.json")
				blockLoading: true
				watchChanges: true
				onFileChanged: this.reload()
    }
    //readonly property string path: Quickshell.shellPath("data/json/md3Palette.json")

}
