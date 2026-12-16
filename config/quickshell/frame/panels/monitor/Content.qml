import Quickshell
import QtQuick
import qs.data as D
import qs.common as C
import Quickshell.Io

Item {
    id: root

    readonly property var content: D.Monitor.process.stuff
    readonly property var cpu: content.cpu
    readonly property var disks: content.disks
    readonly property var memory: content.mem
		readonly property var cores: cpu.cores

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
							id: delegate
                height: 100
                width: 125
                y: height

                anchors {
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
            height: 200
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

							Loader {

							}

            C.ArcGauge {
                icon: "mem"
                used: root.memory.used
                total: root.memory.total
            }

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
