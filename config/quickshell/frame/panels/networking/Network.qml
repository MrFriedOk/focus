import Quickshell
import QtQuick
import qs.data as D
import qs.common as C

Item {
    id: root

    readonly property string tProperty: "networkPanel"
    readonly property int btnSize: 25

    anchors {
        fill: parent
    }

    C.Text {
        horizontalAlignment: Text.AlignHCenter
        text: "Network"
        color: D.Theme.surfaceOn

        anchors {
            top: parent.top
            left: parent.left
            right: parent.right
        }

        font {
            weight: 800
            pointSize: 18
        }

    }

    Rectangle {
        id: close

        width: root.btnSize
        height: width
        radius: width
        color: closeArea.containsMouse ? D.Theme.secondaryOn : D.Theme.secondary

        anchors {
            margins: 10
            top: parent.top
            right: parent.right
        }

        C.Text {
            text: "x"
            color: closeArea.containsMouse ? D.Theme.secondary : D.Theme.secondaryOn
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

        width: root.btnSize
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

    Item {
        id: devicesList

        height: 100

        C.Text {
            text: "devices"
            color: D.Theme.surfaceOn
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter

            anchors {
                top: parent.top
            }

            font {
                weight: 600
            }

        }

        anchors {
            margins: 15
            bottom: parent.bottom
            left: parent.left
            right: parent.right
        }

        ListView {
            spacing: 5
            model: D.Networking.devices

            anchors {
                topMargin: 10
                fill: parent
            }

            delegate: Rectangle {
                height: 40
                radius: D.General.radius
                color: D.Theme.surfaceContainerLow

                anchors {
                    left: parent.left
                    right: parent.right
                }

            }

        }

    }

}
