import qs.data as D
import Quickshell
import QtQuick

Rectangle {
    required property int index
    required property var workspace
    required property var workspaces
    readonly property int id: index + 1
    readonly property bool focused: workspace?.id === id

		height: 10
		property int extra: 10
    width: focused ? height + extra : implicitWidth
		radius: focused ? height : D.General.radius

		Behavior on width {
			NumberAnimation{
				duration: D.General.anim.durShort
			}
		}

		anchors {
			top: parent.top
			bottom: parent.bottom
        verticalCenter: parent.verticalCenter
    }

}
