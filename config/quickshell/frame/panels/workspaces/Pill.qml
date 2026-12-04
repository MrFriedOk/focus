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
		readonly property bool empty: workspace.id === undefined

		height: 10
		property int extra: 10
    width: focused ? height + extra : implicitWidth
		radius: focused ? height : D.General.radius
		color: empty ? D.Theme.surfaceContainerLow : focused ? D.Theme.surfaceOn : D.Theme.surfaceContainerHigh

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
				anchors{
					fill: parent
				}
				onClicked: console.log(root.workspaces.find(wkspc => wkspc.id == root.id))//D.Hyprland.moveWorkspace(root.workspaces.find(wkspc => wkspc.id == root.id))
			}

}
