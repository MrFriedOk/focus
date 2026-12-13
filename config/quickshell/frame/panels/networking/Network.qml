import Quickshell
import QtQuick
import qs.data as D
import qs.common as C

Item {
    id: root

    readonly property string tProperty: "networkPanel"

    anchors {
        fill: parent
    }

    Rectangle {
        id: close

        width: 25
        height: width
        radius: width
        color: closeArea.containsMouse ? D.Theme.primaryOn : D.Theme.primary

        anchors {
            margins: 10
            top: parent.top
            right: parent.right
        }

        C.Text {
            text: "x"
            color: closeArea.containsMouse ? D.Theme.primary : D.Theme.primaryOn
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
            id: closeArea

            hoverEnabled: true
            onClicked: D.Networking.toggle(root.tProperty)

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
