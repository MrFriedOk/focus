import Quickshell
import Quickshell.Wayland
import QtQuick
import qs.data as D
import Quickshell.Services.Pam

Item {
	
		states: 
			State {
				name: "in"
				when: D.Lock.locked
				PropertyChanges {
					animated {
						y: 0//-200
						x: 0//root.width + 200
					}
				}
			}

			Rectangle {
				id: animated
				anchors.fill: parent
				rotation: 35
				scale: 1
				x: -1000
				y: root.width + 1000
				//opacity: D.Lock.progress
			}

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
			id: outline
			Row {
				z: 2
				spacing: 5
				anchors{
					fill: parent
					verticalCenter: parent.verticalCenter
					margins: 15
				}

				Repeater {
					model: 11

					delegate: Rectangle {
						property bool filled: index < root.model
						anchors{

							verticalCenter: parent.verticalCenter
						}
						scale: filled ? 1 : 0
						Behavior on scale {
							NumberAnimation {
								duration: D.General.anim.dur
								easing: Easing.InOutQuad
							}
						}
						required property int index
						height: container.height - 20
						color: D.Theme.surfaceContainerHigh
						width: height
						radius: height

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
						id: container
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
