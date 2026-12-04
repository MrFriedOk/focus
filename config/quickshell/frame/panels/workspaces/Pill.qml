import qs.data as D
import Quickshell
import QtQuick

Rectangle {
    required property var modelData
    required property var workspace
    required property var workspaces
    readonly property bool focused: workspaces[modelData] === workspace

    height: 10
    radius: focused ? height : D.General.radius

    anchors {
        verticalCenter: parent.verticalCenter
    }

}
