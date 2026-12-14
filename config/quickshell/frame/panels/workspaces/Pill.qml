import qs.data as D
import Quickshell
import QtQuick

Rectangle {
	id: root
    required property int index
    required property var workspace
    required property var workspaces
    readonly property int id: index + 1
		readonly property bool focused: workspace?.id === id
		readonly property bool empty: {if (workspaces.values.find(workspace => workspace === undefined)) {return true} else {return false}}

		height: 10
		property int extra: 10
    width: focused ? height + extra : implicitWidth
		radius: focused ? height : D.General.radius
		color: empty ? D.Theme.surfaceContainerLow : focused ? D.Theme.surfaceOn : D.Theme.surfaceContainer

		Behavior on color {
			ColorAnimation {
					duration: D.General.anim.durLong
			}
		}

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
				onClicked: {
					if (!root.empty)
					return D.Hyprland.moveWorkspace(root.workspaces.values.find(workspace => workspace.id === root.id))
					else
					return
				}
			}

}
