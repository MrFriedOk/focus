import Quickshell
import QtQuick
import qs.data as D
import qs.common as C
import Quickshell.Io

Item {
    id: root

    property bool running: false

    width: 400

    Process {
        id: fuzzel

        running: root.running
        command: ["fuzzel"]
    }

    Rectangle {
        radius: D.General.radius
        color: D.Theme.surface

        anchors {
            fill: parent
        }

        Rectangle {
            height: 50
            radius: parent.radius
            color: D.Theme.secondaryContainer

            anchors {
                top: parent.top
                left: parent.left
                right: parent.right
                margins: 20
            }

            C.TextInput {
                anchors {
                    leftMargin: 15
                    rightMargin: leftMargin
                    fill: parent
                }

            }

        }

    }

}
