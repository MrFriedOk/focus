import qs.data as D
import Quickshell
import QtQuick
import QtQuick.Shapes
import qs.common as C

Rectangle {
    id: root

    required property string icon
    required property color colorOn

    width: parent.height
    radius: D.General.radius
    color: D.Theme.tertiaryContainer

    C.Text {
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        text: root.icon

        anchors {
            fill: parent
        }

    }

    MouseArea {
        anchors {
            fill: parent
        }

    }

}
