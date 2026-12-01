import Quickshell
import QtQuick
import qs.data as D
import qs.common as C
import Quickshell.Io

Scope {
    id: root

    property bool running: false

    Process {
        id: fuzzel

        running: root.running
        command: ["fuzzel"]
    }

    Rectangle {
        width: 400
        radius: D.General.radius
        color: D.Theme.secondaryContainerOn

        anchors {
            left: parent.left
            top: parent.top
            bottom: parent.bottom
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
                    fill: parent
                }

            }

        }

    }

}
