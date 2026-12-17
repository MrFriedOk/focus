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

		Connections {
			target: D.Monitor
			function onShowChanged() {
				root.verboseScreen = "none"
			}
		}

		readonly property var content: D.Monitor.process.stuff
		property string verboseScreen: "none"
    readonly property var cpu: content.cpu
    readonly property var disks: content.disks
    readonly property var memory: content.mem
		readonly property var cores: cpu.cores
		readonly property bool none: content === null || cpu === null || disks === null || memory === null || cores === null

		function toggle(screen: string): void {
			//console.log(screen)
			if (screen === root.verboseScreen) {
				root.verboseScreen = "none"
				return
			}
			else
				root.verboseScreen = screen;

		}

		
    Column {
        spacing: 15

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
								hovered: cpuArea.containsMouse

								MouseArea {
									id: cpuArea
									hoverEnabled: true
                    onClicked: root.toggle("cores")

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
						visible: !(root.verboseScreen === "none")
						//item.height: parent.progress
						//property real progress: visible ? 1 : 0
						sourceComponent: switch (root.verboseScreen) {
							case "cores" :
							return coresC
						}
Component {
			id: coresC

			Rectangle {

				Component.onCompleted: show = true
property bool show: false
							property real progress: show ? 1 : 0
				opacity: progress//verbose.progress //parent.progress
							
                height: 100
anchors {
                    horizontalCenter: parent.horizontalCenter
                    horizontalCenterOffset: 5
                }
								

            }
		}



						
							Behavior on progress {
								NumberAnimation {
									duration: D.General.anim.durLong

								}
							}
						anchors{
							left: parent.left
							right: parent.right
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
							id: graph
							
							Component.onCompleted: graphAnim.start()
							
							ParallelAnimation{
								id: graphAnim
								NumberAnimation {
									target: graph
									property: "opacity"
									from: 0
									to: 1
								}
							}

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
