import qs.data as D
import Quickshell
import QtQuick
import QtQuick.Shapes
import qs.common as C

Rectangle {
    id: root

    required property string icon
    required property color colorOn
    required property color colorBase

    signal click()

    color: mArea.containsMouse ? colorOn : colorBase
    width: parent.height
    radius: D.General.radius

    C.Text {
        color: mArea.containsMouse ? root.colorBase : root.colorOn
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        text: root.icon

        anchors {
            fill: parent
        }

    }

    MouseArea {
        id: mArea

        hoverEnabled: true
        onClicked: root.click()

        anchors {
            fill: parent
        }

    }

    Behavior on color {
        ColorAnimation {
            duration: D.General.anim.dur
        }

    }

}
