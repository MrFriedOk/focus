import Quickshell
import Quickshell.Wayland
import QtQuick
import qs.data as D
import Quickshell.Services.Pam

Item {
    id: root

		property string text: ""
		property int model: text.length

		signal submit()

		function clear(): void {
			input.text = "";
			root.text = "";
		}

    anchors {
        fill: parent
    }

		Rectangle {
			Row {
				spacing: 5
				anchors{
					fill: parent
				}

				Repeater {
					model: root.model

					delegate: Rectangle {

					}
					
				}
			}
        width: 350
        height: 45
        y: 800
        radius: D.General.radius
        color: D.Theme.outline

        anchors {
            horizontalCenter: parent.horizontalCenter
					}

					Rectangle{
						anchors{
							fill: parent
							margins: 1
						}
						color: D.Theme.surface
						radius: parent.radius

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

    }

}
