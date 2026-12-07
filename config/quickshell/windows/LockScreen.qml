import Quickshell
import Quickshell.Wayland
import QtQuick
import qs.data as D
import Quickshell.Services.Pam

Item {
    id: root

    property string text: ""

		signal submit()

		function clear(): void {
			input.text = "";
			root.text = "";
		}

    anchors {
        fill: parent
    }

    Rectangle {
        width: 350
        height: 45
        y: 800
        radius: D.General.radius
        color: D.Theme.primary

        anchors {
            horizontalCenter: parent.horizontalCenter
        }

        TextInput {
            id: input

            opacity: 0
            echoMode: TextInput.NoEcho
            onTextChanged: root.text = text
            focus: true
            onAccepted: root.submit()

            anchors {
                fill: parent
            }

        }

    }

    Rectangle {
        id: escapeBox

        width: 100
        height: 100

        //property bool locked: D.Lock.locked
        anchors {
            top: parent.top
            right: parent.right
        }

        MouseArea {
            onClicked: D.Lock.unlock()

            anchors {
                fill: parent
            }

        }

    }

}
