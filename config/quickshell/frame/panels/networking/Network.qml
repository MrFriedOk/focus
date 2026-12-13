import Quickshell
import QtQuick
import qs.data as D
import qs.common as C

Item {
    anchors {
        fill: parent
    }

    Rectangle {
        id: rfkill

        width: 25
        height: width
        radius: width
        color: rfkillArea.containsMouse ? D.Theme.primaryOn : D.Theme.primary

        anchors {
            margins: 10
            top: parent.top
            left: parent.left
        }

        C.Text {
            text: D.Networking.wifi ? "I" : "O"
            color: rfkillArea.containsMouse ? D.Theme.primary : D.Theme.primaryOn
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter

            anchors {
                fill: parent
            }

            font {
                weight: 600
            }

        }

        MouseArea {
            id: rfkillArea

            hoverEnabled: true
            onClicked: D.Networking.rfkillToggle()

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

}
