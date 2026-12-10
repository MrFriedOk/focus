import Quickshell
import QtQuick
import qs.data as D
import qs.common as C

Item {
    required property var used
    required property var total
    required property var icon

    Component.onCompleted: console.log(icon)

    Rectangle {
        color: D.Theme.surfaceContainerLow
        height: 100

        anchors {
            left: parent.left
            right: parent.right
        }

    }

}
