import qs.data as D
import Quickshell
import QtQuick
import Quickshell.Hyprland
Rectangle {
	id: root
    required property int index
    required property list<HyprlandWorkspace> workspace
    required property HyprlandWorkspace workspaces
    readonly property int id: index + 1
		readonly property bool focused: workspace?.id === id
		readonly property bool empty: workspace === undefined

		height: 10
		property int extra: 10
    width: focused ? height + extra : implicitWidth
		radius: focused ? height : D.General.radius
		color: empty ? D.Theme.surfaceContainerLow : focused ? D.Theme.surfaceOn : D.Theme.surfaceContainer

		Behavior on width {
			NumberAnimation{
				duration: D.General.anim.durShort
			}
		}

		anchors {
        verticalCenter: parent.verticalCenter
			}

			MouseArea{
				id: mArea
				hoverEnabled: true
				enabled: !root.empty
				anchors{
					fill: parent
				}
				onClicked: D.Hyprland.moveWorkspace(root.workspaces.values.find(workspace => workspace.id === root.id))
			}

}
