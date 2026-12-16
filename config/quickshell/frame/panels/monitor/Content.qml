import Quickshell
import QtQuick
import qs.data as D
import qs.common as C
import Quickshell.Io

Item {
	Rectangle {
		anchors{
			fill: parent
		}
		color: D.Theme.surface

		//opacity: root.content ? 
		visible: root.none

	}
    id: root

    readonly property var content: D.Monitor.process.stuff
    readonly property var cpu: content.cpu
    readonly property var disks: content.disks
    readonly property var memory: content.mem
		readonly property var cores: cpu.cores
		readonly property bool none: content === null || cpu === null || disks === null || memory === null || !cores

		Component {
			id: coresC

Rectangle {
							function toggle(): void {
								console.log("hi")
								show = !show
							}
							property bool show: false
							property real progress: show ? 1 : 0
							Behavior on progress {
								NumberAnimation {
									duration: D.General.anim.durLong

								}
							}
                height: 100
anchors {
									left: parent.left
									right: parent.right
                    horizontalCenter: parent.horizontalCenter
                    horizontalCenterOffset: 5
                }
								

            }
		}

    Column {
        spacing: 5

        anchors {
            fill: parent
        }

        Row {
            height: 100
            spacing: 50

            anchors {
                left: parent.left
                right: parent.right
            }

            C.ArcGauge {
                icon: "cpu"
                used: root.cpu.cpu_global
                total: 100

                MouseArea {
                    hoverEnabled: true
                    onClicked: delegate.toggle()

                    anchors {
                        fill: parent
                    }

                }

							}

            C.ArcGauge {
                icon: "mem"
                used: root.memory.used
                total: root.memory.total
            }

					}

					Loader {
						id: verbose
						sourceComponent: coresC
					}

        ListView {
            //onCountChanged: console.log("count:", count)
            ///onItemAdded: (index, item) => {
            //    return console.log("added", index);
            ///}
            //onModelChanged: console.log("model:", typeof model, Array.isArray(model), model ? model.length : "none")

            model: root.disks
            height: 500
            spacing: 5

            anchors {
                left: parent.left
                right: parent.right
            }

            delegate: C.BarGraph {
                required property var modelData

                total: modelData.total
                used: total - modelData.available
                icon: modelData.mp
                height: 50

                anchors {
                    margins: 5
                    left: parent.left
                    right: parent.right
                }

            }

        }

    }

}
