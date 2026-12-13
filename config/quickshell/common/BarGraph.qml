import Quickshell
import QtQuick
import qs.data as D
import qs.common as C

Item {
    //Component.onCompleted: console.log(icon)

    required property var used
    required property var total
    required property var icon

    Rectangle {
        color: "white" //D.Theme.surfaceContainerLow

        anchors {
            fill: parent
        }

    }

}
